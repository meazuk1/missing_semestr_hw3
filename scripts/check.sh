#!/usr/bin/env bash
# Автоматическая проверка восстановления (уровень 10).
# Нужны только Docker с Compose и curl.
#   ./scripts/check.sh            # N=5 по умолчанию
#   N=10 ./scripts/check.sh
set -Eeuo pipefail

cd "$(dirname "$0")/.."

N="${N:-5}"
HTTP_TIMEOUT="${HTTP_TIMEOUT:-5}"     # тайм-аут одного HTTP-запроса, с
WAIT_TIMEOUT="${WAIT_TIMEOUT:-90}"    # тайм-аут ожидания готовности, с
BACKUP_DIR="${BACKUP_DIR:-$PWD/backups}"

# Уникальное имя проекта: свои контейнеры, сеть и volume, без container_name
PROJECT="hw3check-$(date +%Y%m%d%H%M%S)-$$"
STAGE="init"
CLEANED=0

log()  { printf '[%s] [%s] %s\n' "$(date +%H:%M:%S)" "$STAGE" "$*"; }
fail() { printf '[%s] [%s] FAIL: %s\n' "$(date +%H:%M:%S)" "$STAGE" "$*" >&2; exit 1; }
stage() { STAGE="$1"; log "=== $2 ==="; }

# Все команды Compose — только для своего проекта; APP_PORT=0 => свободный порт хоста
dc() { APP_PORT=0 APP_HOST=127.0.0.1 docker compose -p "$PROJECT" -f compose.yaml "$@"; }

cleanup() {
  local code=$?
  if [ "$CLEANED" -eq 0 ]; then
    echo "[cleanup] удаляю тестовый проект $PROJECT (контейнеры, сеть, volume, образ)" >&2
    dc down -v --remove-orphans --rmi local --timeout 10 >/dev/null 2>&1 || true
  fi
  if [ "$code" -ne 0 ]; then
    echo "[cleanup] проверка провалилась на этапе: $STAGE (код $code)" >&2
  fi
  exit "$code"
}
trap cleanup EXIT
trap 'fail "команда завершилась с ошибкой (строка $LINENO): $BASH_COMMAND"' ERR
trap 'STAGE="$STAGE (прервано)"; exit 130' INT TERM

for tool in docker curl; do
  command -v "$tool" >/dev/null || fail "не найден $tool"
done
docker compose version >/dev/null || fail "нет docker compose"

# --- HTTP-помощники -------------------------------------------------------
base_url() {
  local hp
  hp="$(dc port app 8000 2>/dev/null | head -n1)" || return 1
  [ -n "$hp" ] || return 1
  echo "http://127.0.0.1:${hp##*:}"
}

# http_code METHOD PATH -> печатает HTTP-код (000 при ошибке соединения)
http_code() {
  local url
  url="$(base_url)" || { echo 000; return 0; }
  curl -s -o /dev/null -w '%{http_code}' --max-time "$HTTP_TIMEOUT" -X "$1" "$url$2" || true
}

# get_count METHOD PATH -> печатает значение count из JSON
get_count() {
  local url body
  url="$(base_url)" || fail "не удалось узнать порт приложения"
  body="$(curl -fsS --max-time "$HTTP_TIMEOUT" -X "$1" "$url$2")" \
    || fail "$1 $2 не вернул 200"
  printf '%s' "$body" | sed -n 's/.*"count": *\([0-9][0-9]*\).*/\1/p'
}

expect_count() {  # expect_count METHOD PATH EXPECTED
  local got
  got="$(get_count "$1" "$2")"
  [ "$got" = "$3" ] || fail "$1 $2: ожидали count=$3, получили '$got'"
  log "$1 $2 -> count=$got (ok)"
}

expect_code() {   # expect_code METHOD PATH CODE
  local got
  got="$(http_code "$1" "$2")"
  [ "$got" = "$3" ] || fail "$1 $2: ожидали HTTP $3, получили $got"
  log "$1 $2 -> HTTP $got (ok)"
}

wait_until() {    # wait_until DESCRIPTION COMMAND...
  local desc="$1"; shift
  local deadline=$(( $(date +%s) + WAIT_TIMEOUT ))
  until "$@"; do
    [ "$(date +%s)" -lt "$deadline" ] || fail "тайм-аут ${WAIT_TIMEOUT}s: $desc"
    sleep 1
  done
  log "готово: $desc"
}

app_ready()    { [ "$(http_code GET /readyz)" = 200 ]; }
redis_healthy() {
  local id
  id="$(dc ps -q redis)"
  [ -n "$id" ] && [ "$(docker inspect -f '{{.State.Health.Status}}' "$id" 2>/dev/null)" = healthy ]
}

# --- 1. Новый проект с пустым хранилищем ----------------------------------
stage "1-up" "Запуск тестового проекта $PROJECT"
dc up -d --build --wait --wait-timeout "$WAIT_TIMEOUT" >/dev/null
wait_until "приложение готово (/readyz 200)" app_ready

# --- 2. Счётчик 0 -> N ----------------------------------------------------
stage "2-counter" "Проверка счётчика: 0, затем $N POST"
expect_count GET / 0
for i in $(seq 1 "$N"); do
  expect_count POST /increment "$i"
done
expect_count GET / "$N"

# --- 3. Пересоздание только app -------------------------------------------
stage "3-recreate-app" "Пересоздание контейнера app"
old_id="$(dc ps -q app)"
dc up -d --no-deps --force-recreate --wait --wait-timeout "$WAIT_TIMEOUT" app >/dev/null
new_id="$(dc ps -q app)"
[ "$old_id" != "$new_id" ] || fail "контейнер app не был пересоздан"
log "app: ${old_id:0:12} -> ${new_id:0:12}"
wait_until "приложение готово после пересоздания" app_ready
expect_count GET / "$N"

# --- 4. Остановка и запуск Redis ------------------------------------------
stage "4-redis-outage" "Остановка Redis"
dc stop redis >/dev/null
expect_code GET /healthz 200
expect_code GET /readyz 503
expect_code POST /increment 503

stage "4-redis-restore" "Запуск Redis без перезапуска app"
app_before="$(dc ps -q app)"
app_started="$(docker inspect -f '{{.State.StartedAt}}' "$app_before")"
dc start redis >/dev/null
wait_until "redis healthy" redis_healthy
wait_until "приложение снова готово" app_ready
[ "$(dc ps -q app)" = "$app_before" ] \
  && [ "$(docker inspect -f '{{.State.StartedAt}}' "$app_before")" = "$app_started" ] \
  || fail "контейнер app перезапускался"
expect_count GET / "$N"
expect_count POST /increment "$((N + 1))"
FINAL=$((N + 1))

# --- 5. Резервная копия ---------------------------------------------------
stage "5-backup" "Согласованная резервная копия данных Redis"
dc exec -T redis redis-cli SAVE >/dev/null
dc stop app redis >/dev/null          # штатная остановка: Redis сбрасывает данные на диск
volume="$(docker volume ls -q \
  --filter "label=com.docker.compose.project=$PROJECT" \
  --filter "label=com.docker.compose.volume=redis-data")"
[ -n "$volume" ] || fail "не найден volume redis-data проекта"
mkdir -p "$BACKUP_DIR"
backup_file="$BACKUP_DIR/$PROJECT-redis-data.tar.gz"
# tar -p сохраняет права и владельцев; используем уже скачанный образ redis
docker run --rm \
  -v "$volume":/data:ro \
  -v "$BACKUP_DIR":/backup \
  redis:7.4-alpine \
  tar -czpf "/backup/$(basename "$backup_file")" -C /data .
[ -s "$backup_file" ] || fail "файл бэкапа пуст или не создан"
log "бэкап: $backup_file ($(wc -c <"$backup_file") байт)"
log "содержимое:"
tar -tvzf "$backup_file" | sed 's/^/    /'
tar -tzf "$backup_file" | grep -q 'appendonlydir' || fail "в бэкапе нет appendonlydir"

# --- 6. Удаление проекта вместе с volumes ---------------------------------
stage "6-down" "docker compose down -v"
dc down -v --remove-orphans --rmi local --timeout 10 >/dev/null
CLEANED=1
left="$(docker ps -aq --filter "label=com.docker.compose.project=$PROJECT")$(docker volume ls -q --filter "label=com.docker.compose.project=$PROJECT")"
[ -z "$left" ] || fail "после down -v остались ресурсы проекта"

STAGE="done"
log "ВСЕ ПРОВЕРКИ ПРОЙДЕНЫ: N=$N, итоговый count=$FINAL, бэкап $backup_file"
