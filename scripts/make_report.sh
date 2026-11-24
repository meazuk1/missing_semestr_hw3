#!/usr/bin/env bash
# Прогоняет проверки уровней 4, 6, 8 и два запуска check.sh (уровень 10),
# сохраняет вывод в reports/*.log и собирает REPORT.md.
#   ./scripts/make_report.sh
set -Eeuo pipefail
cd "$(dirname "$0")/.."

PORT="${APP_PORT:-8080}"
URL="http://127.0.0.1:$PORT"
mkdir -p reports

run() { printf '\n$ %s\n' "$*"; "$@"; }
req() {  # req METHOD PATH — печатает тело и HTTP-код
  printf '\n$ curl -sS -X %s %s%s\n' "$1" "$URL" "$2"
  curl -sS --max-time 5 -X "$1" -w '\n-> HTTP %{http_code}\n' "$URL$2" || true
}
wait_http() {
  for _ in $(seq 1 60); do
    curl -fs --max-time 2 "$URL/healthz" >/dev/null 2>&1 && return 0
    sleep 1
  done
  echo "тайм-аут ожидания $URL/healthz" >&2; return 1
}

# ---------------------------------------------------------------- уровень 4
level4() {
  docker rm -f hw3-l4 >/dev/null 2>&1 || true
  run docker build -t hw3-app .
  run docker run -d --name hw3-l4 -p "127.0.0.1:$PORT:8000" \
    -e GREETING="Привет из Docker!" hw3-app
  wait_http
  req GET /
  req POST /increment
  req POST /increment
  req POST /increment
  req GET /
  req GET /readyz
  run docker logs hw3-l4
  run docker rm -f hw3-l4
}

# ---------------------------------------------------------------- уровень 6
level6() {
  local dc=(docker compose -f compose.sqlite.yaml)
  [ -f .env ] || run cp .env.example .env
  run cat .env
  "${dc[@]}" down -v >/dev/null 2>&1 || true
  run "${dc[@]}" up -d --build --wait
  req GET /
  req POST /increment
  req POST /increment
  req POST /increment
  run "${dc[@]}" ps
  echo; echo "# id контейнера до: $("${dc[@]}" ps -q app)"
  run "${dc[@]}" down          # без -v: volume остаётся
  run docker volume ls --filter name=hw3-sqlite
  run "${dc[@]}" up -d --wait
  echo; echo "# id контейнера после: $("${dc[@]}" ps -q app)"
  req GET /                    # тот же count
  run "${dc[@]}" logs app
  run "${dc[@]}" down -v
}

# ---------------------------------------------------------------- уровень 8
level8() {
  local dc=(docker compose -p hw3)
  "${dc[@]}" down -v >/dev/null 2>&1 || true
  run "${dc[@]}" up -d --build --wait
  run "${dc[@]}" ps
  req GET /
  req POST /increment
  req POST /increment
  req POST /increment
  req POST /increment
  echo; echo "# N = 4"
  run "${dc[@]}" down          # без -v
  run "${dc[@]}" up -d --wait
  req GET /                    # ожидаем count=4

  run "${dc[@]}" stop redis
  req GET /healthz             # 200
  req GET /readyz              # 503
  req POST /increment          # 503
  req GET /                    # 503
  local app_id; app_id="$("${dc[@]}" ps -q app)"
  echo; echo "# app StartedAt до: $(docker inspect -f '{{.State.StartedAt}}' "$app_id")"
  run "${dc[@]}" start redis
  run "${dc[@]}" up -d --wait --no-recreate   # ждём healthy, ничего не пересоздаём
  echo; echo "# app StartedAt после: $(docker inspect -f '{{.State.StartedAt}}' "$app_id")"
  req GET /readyz              # 200
  req GET /                    # count=4
  req POST /increment          # count=5

  echo; echo "# --- ограничения уровня 10 ---"
  run "${dc[@]}" exec -T app id
  run docker inspect -f 'ReadonlyRootfs={{.HostConfig.ReadonlyRootfs}} Memory={{.HostConfig.Memory}} NanoCpus={{.HostConfig.NanoCpus}} User={{.Config.User}}' "$app_id"
  run "${dc[@]}" exec -T app sh -c 'touch /app/x 2>&1 || true'
  run docker inspect -f '{{json .NetworkSettings.Ports}}' "$("${dc[@]}" ps -q redis)"
  run "${dc[@]}" logs app
  run "${dc[@]}" down -v
}

level10() {
  for i in 1 2; do
    echo; echo "########## запуск $i ##########"
    ./scripts/check.sh
  done
}

for lvl in 4 6 8 10; do
  echo ">>> уровень $lvl -> reports/level$lvl.log"
  "level$lvl" 2>&1 | tee "reports/level$lvl.log"
done

{
  echo "# Отчёт о проверках"
  echo
  echo "Сгенерировано \`./scripts/make_report.sh\` $(date '+%Y-%m-%d %H:%M'), $(docker --version), $(docker compose version)."
  for lvl in 4 6 8 10; do
    case $lvl in
      4)  t="Уровень 4 — один контейнер (сборка, порт, GREETING, счётчик, логи)";;
      6)  t="Уровень 6 — Compose + SQLite в именованном volume, пересоздание контейнера";;
      8)  t="Уровень 8 — app + Redis: down/up, остановка и запуск Redis, ограничения";;
      10) t="Уровень 10 — два запуска scripts/check.sh подряд";;
    esac
    echo; echo "## $t"; echo; echo '```text'; cat "reports/level$lvl.log"; echo '```'
  done
} > REPORT.md
echo ">>> готово: REPORT.md"
