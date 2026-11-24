# ДЗ 3 — Docker

Учебное приложение со счётчиком ([app/](app/), код не изменён) упаковано в Docker.
Нужны только Docker с Compose и curl.

## Структура

| Файл | Назначение |
| --- | --- |
| `Dockerfile` | Образ на `python:3.13-slim`, пользователь UID 10001, healthcheck на `/healthz` |
| `.dockerignore` | В контекст сборки попадают только `app/app.py` и `app/requirements.txt` |
| `compose.sqlite.yaml` | Уровень 6: одно приложение, SQLite в volume `sqlite-data` |
| `compose.yaml` | Уровни 8–10: `app` + `redis`, volume `redis-data`, healthchecks, ограничения |
| `.env.example` | Настраиваемые порт и приветствие |
| `scripts/check.sh` | Уровень 10: автоматическая проверка восстановления |
| `scripts/make_report.sh` | Прогоняет все проверки и собирает `REPORT.md` |
| `REPORT.md`, `reports/` | Отчёт о проверках |

## Уровень 4 — один контейнер

```sh
docker build -t hw3-app .
docker run -d --name hw3-l4 -p 127.0.0.1:8080:8000 -e GREETING="Привет из Docker!" hw3-app
curl -fsS http://127.0.0.1:8080/
curl -fsS -X POST http://127.0.0.1:8080/increment
docker logs hw3-l4
docker rm -f hw3-l4
```

## Уровень 6 — Compose и SQLite

```sh
cp .env.example .env          # APP_PORT, APP_HOST, GREETING
docker compose -f compose.sqlite.yaml up -d --build --wait
curl -fsS -X POST http://127.0.0.1:8080/increment
docker compose -f compose.sqlite.yaml down       # без -v: volume сохраняется
docker compose -f compose.sqlite.yaml up -d --wait
curl -fsS http://127.0.0.1:8080/                 # тот же count
```

Настройки (`.env`):

| Переменная | По умолчанию | Значение |
| --- | --- | --- |
| `APP_PORT` | `8080` | Порт на компьютере (`0` — любой свободный) |
| `APP_HOST` | `127.0.0.1` | Адрес публикации порта |
| `GREETING` | `Hello, Docker!` | Поле `greeting` |

SQLite лежит в именованном volume `sqlite-data`, смонтированном в `/data`.

## Уровень 8 — app + Redis

```sh
docker compose up -d --build --wait
curl -fsS -X POST http://127.0.0.1:8080/increment
docker compose down && docker compose up -d --wait   # count сохраняется
docker compose stop redis                            # /healthz 200, /readyz и POST 503
docker compose start redis                           # app продолжает без перезапуска
```

Настройки `compose.yaml`:

- `app`: `STORAGE=redis`, `REDIS_URL=redis://redis:6379/0` (по имени сервиса),
  публикуется только порт `${APP_HOST}:${APP_PORT}:8000`, `depends_on: redis (service_healthy)`,
  healthcheck — запрос к `/healthz` из Python (в slim-образе нет curl).
- `redis`: `redis:7.4-alpine`, порт **не** публикуется, volume `redis-data:/data`,
  на диск пишутся AOF (`--appendonly yes`) и RDB-снимки (`--save 60 1`),
  healthcheck — `redis-cli ping`.

## Уровень 10 — ограничения и проверка восстановления

Ограничения `app` в `compose.yaml`: `user: "10001:10001"`, `read_only: true`
(плюс `tmpfs: /tmp`), `mem_limit: 256m`, `cpus: 1.0`.

```sh
./scripts/check.sh          # N=5; можно N=10 ./scripts/check.sh
```

Что делает скрипт:

1. Поднимает отдельный проект `hw3check-<время>-<pid>` с пустым volume
   (порт хоста выбирается автоматически, `APP_PORT=0`) и ждёт готовности.
2. Проверяет `count=0`, делает `N` POST, проверяет `count=N`.
3. Пересоздаёт только `app` (`--no-deps --force-recreate`), проверяет `N`.
4. Останавливает Redis: `/healthz` 200, `/readyz` и `POST /increment` 503;
   запускает Redis, проверяет, что `app` не перезапускался, `GET /` = `N`, POST = `N+1`.
5. Делает `redis-cli SAVE`, штатно останавливает `app` и `redis` и копирует весь
   volume через `tar -p --numeric-owner` в `backups/<проект>-redis-data.tar.gz`.
6. Выполняет `down -v` и проверяет, что ресурсов проекта не осталось.

У каждого HTTP-запроса есть тайм-аут (`HTTP_TIMEOUT`, 5 с), у ожиданий тоже (`WAIT_TIMEOUT`, 90 с).
При ошибке выводится этап (`FAIL` с указанием этапа) и код возврата ≠ 0.
`trap` удаляет только ресурсы своего проекта; `container_name` и общие volumes не используются.

## Отчёт

```sh
./scripts/make_report.sh    # пишет reports/level*.log и REPORT.md
```

Скрипт рассчитывает на порт 8080 (или `APP_PORT=... ./scripts/make_report.sh`,
тогда то же значение должно стоять в `.env`).
