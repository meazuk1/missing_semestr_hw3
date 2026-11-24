# Отчёт о проверках

Сгенерировано `./scripts/make_report.sh` 2026-11-24 16:52, Docker version 29.9.3, build 5457199, Docker Compose version v5.7.1.

## Уровень 4 — один контейнер (сборка, порт, GREETING, счётчик, логи)

```text

$ docker build -t hw3-app .
#0 building with "desktop-linux" instance using docker driver

#1 [internal] load build definition from Dockerfile
#1 transferring dockerfile: 1.11kB done
#1 DONE 0.0s

#2 [internal] load metadata for docker.io/library/python:3.13-slim
#2 DONE 3.3s

#3 [internal] load .dockerignore
#3 transferring context: 157B done
#3 DONE 0.0s

#4 [internal] load build context
#4 transferring context: 5.95kB done
#4 DONE 0.0s

#5 [1/6] FROM docker.io/library/python:3.13-slim@sha256:1b5c0692836eae9b028cc352d7146872f36939aa1fb0de24d3ef6df307b956c9
#5 resolve docker.io/library/python:3.13-slim@sha256:1b5c0692836eae9b028cc352d7146872f36939aa1fb0de24d3ef6df307b956c9 done
#5 sha256:5a68082d8c2a89d359aeceb86b41906db17bb84f454d9ea6af2ae3e011d30b85 0B / 246B 0.2s
#5 sha256:5a68082d8c2a89d359aeceb86b41906db17bb84f454d9ea6af2ae3e011d30b85 246B / 246B 0.3s done
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 0B / 11.86MB 0.2s
#5 sha256:374d74f3f7088077af53ff5725d7942c1f65ebe6eeb72161bbd37954fb861ee0 0B / 1.27MB 0.2s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 0B / 30.20MB 0.2s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 1.05MB / 11.86MB 1.1s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 2.10MB / 11.86MB 1.5s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 3.15MB / 11.86MB 1.7s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 4.19MB / 11.86MB 2.1s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 5.24MB / 11.86MB 2.3s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 6.29MB / 11.86MB 2.4s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 7.34MB / 11.86MB 2.7s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 8.39MB / 11.86MB 3.2s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 9.44MB / 11.86MB 3.3s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 10.49MB / 11.86MB 3.6s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 2.10MB / 30.20MB 3.9s
#5 sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 11.86MB / 11.86MB 4.2s done
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 4.19MB / 30.20MB 4.5s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 6.29MB / 30.20MB 5.1s
#5 sha256:374d74f3f7088077af53ff5725d7942c1f65ebe6eeb72161bbd37954fb861ee0 0B / 1.27MB 5.3s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 8.39MB / 30.20MB 5.6s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 10.49MB / 30.20MB 6.0s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 12.58MB / 30.20MB 6.3s
#5 sha256:374d74f3f7088077af53ff5725d7942c1f65ebe6eeb72161bbd37954fb861ee0 1.05MB / 1.27MB 6.5s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 14.68MB / 30.20MB 6.6s
#5 sha256:374d74f3f7088077af53ff5725d7942c1f65ebe6eeb72161bbd37954fb861ee0 1.27MB / 1.27MB 7.1s done
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 17.83MB / 30.20MB 7.2s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 19.92MB / 30.20MB 7.7s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 22.02MB / 30.20MB 8.1s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 24.12MB / 30.20MB 8.4s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 26.21MB / 30.20MB 8.9s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 28.31MB / 30.20MB 9.2s
#5 sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 30.20MB / 30.20MB 9.7s done
#5 extracting sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6
#5 extracting sha256:48fb00926fe468d83ca04ee6775f36350d17e0f328dfcb03aadb5de0c52ae3f6 0.3s done
#5 DONE 10.0s

#5 [1/6] FROM docker.io/library/python:3.13-slim@sha256:1b5c0692836eae9b028cc352d7146872f36939aa1fb0de24d3ef6df307b956c9
#5 extracting sha256:374d74f3f7088077af53ff5725d7942c1f65ebe6eeb72161bbd37954fb861ee0 0.0s done
#5 extracting sha256:cda0d73a344742ea41760acd07d884d384ede45b49e9efc24569acc6006a15eb 0.1s done
#5 DONE 10.2s

#5 [1/6] FROM docker.io/library/python:3.13-slim@sha256:1b5c0692836eae9b028cc352d7146872f36939aa1fb0de24d3ef6df307b956c9
#5 extracting sha256:5a68082d8c2a89d359aeceb86b41906db17bb84f454d9ea6af2ae3e011d30b85 done
#5 DONE 10.2s

#6 [2/6] WORKDIR /app
#6 DONE 0.1s

#7 [3/6] COPY app/requirements.txt .
#7 DONE 0.0s

#8 [4/6] RUN pip install -r requirements.txt
#8 1.076 Collecting redis==5.2.1 (from -r requirements.txt (line 1))
#8 1.563   Downloading redis-5.2.1-py3-none-any.whl.metadata (9.1 kB)
#8 1.669 Downloading redis-5.2.1-py3-none-any.whl (261 kB)
#8 2.148 Installing collected packages: redis
#8 2.228 Successfully installed redis-5.2.1
#8 2.229 WARNING: Running pip as the 'root' user can result in broken permissions and conflicting behaviour with the system package manager, possibly rendering your system unusable. It is recommended to use a virtual environment instead: https://pip.pypa.io/warnings/venv. Use the --root-user-action option if you know what you are doing and want to suppress this warning.
#8 DONE 2.3s

#9 [5/6] COPY app/app.py .
#9 DONE 0.0s

#10 [6/6] RUN groupadd --system --gid 10001 app     && useradd --system --uid 10001 --gid app --no-create-home app     && mkdir -p /data     && chown app:app /data
#10 0.092 useradd warning: app's uid 10001 is greater than SYS_UID_MAX 999
#10 DONE 0.1s

#11 exporting to image
#11 exporting layers 0.1s done
#11 exporting manifest sha256:a9f4bda208a9a8a4202b5359ab0bebae5bec678106a1b99c446f6ab851694de4 done
#11 exporting config sha256:4e719ccc1b0fe169d1e909367bedbf341090d4c01a18c0545714755c5be36414 done
#11 exporting attestation manifest sha256:acbb895015c563606ee83634ad2c627592ca5c49e05e9a1f8e6b3bb4f487404c done
#11 exporting manifest list sha256:ef40721a7dab977908deb1374c97fa2e9aa2144d79ac4034ddac304d211e507f done
#11 naming to docker.io/library/hw3-app:latest done
#11 unpacking to docker.io/library/hw3-app:latest
#11 unpacking to docker.io/library/hw3-app:latest 0.5s done
#11 DONE 0.6s

$ docker run -d --name hw3-l4 -p 127.0.0.1:8080:8000 -e GREETING=Привет из Docker! hw3-app
dc31f799960b73746f70dfd76b2de9e393619345b3f15f9e4edca0e5d8fe8c19

$ curl -sS -X GET http://127.0.0.1:8080/
{"greeting": "Привет из Docker!", "count": 0, "hostname": "dc31f799960b", "storage": "sqlite"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Привет из Docker!", "count": 1, "hostname": "dc31f799960b", "storage": "sqlite"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Привет из Docker!", "count": 2, "hostname": "dc31f799960b", "storage": "sqlite"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Привет из Docker!", "count": 3, "hostname": "dc31f799960b", "storage": "sqlite"}
-> HTTP 200

$ curl -sS -X GET http://127.0.0.1:8080/
{"greeting": "Привет из Docker!", "count": 3, "hostname": "dc31f799960b", "storage": "sqlite"}
-> HTTP 200

$ curl -sS -X GET http://127.0.0.1:8080/readyz
{"status": "ready", "storage": "sqlite"}
-> HTTP 200

$ docker logs hw3-l4
2026-11-24 13:50:01,342 listening port=8000 storage=sqlite
2026-11-24 13:50:02,286 http 172.17.0.1 "GET /healthz HTTP/1.1" 200 -
2026-11-24 13:50:02,305 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-24 13:50:02,322 http 172.17.0.1 "POST /increment HTTP/1.1" 200 -
2026-11-24 13:50:02,335 http 172.17.0.1 "POST /increment HTTP/1.1" 200 -
2026-11-24 13:50:02,347 http 172.17.0.1 "POST /increment HTTP/1.1" 200 -
2026-11-24 13:50:02,358 http 172.17.0.1 "GET / HTTP/1.1" 200 -
2026-11-24 13:50:02,367 http 172.17.0.1 "GET /readyz HTTP/1.1" 200 -

$ docker rm -f hw3-l4
hw3-l4
```

## Уровень 6 — Compose + SQLite в именованном volume, пересоздание контейнера

```text

$ cp .env.example .env

$ cat .env
# Скопируйте в .env и поменяйте при необходимости: cp .env.example .env
# Порт на компьютере, на котором доступно приложение
APP_PORT=8080
# Адрес, на котором публикуется порт (127.0.0.1 — только локально)
APP_HOST=127.0.0.1
# Текст поля greeting
GREETING=Hello from Compose!

$ docker compose -f compose.sqlite.yaml up -d --build --wait
 Image hw3-app:latest Building 
#1 [internal] load local bake definitions
#1 reading from stdin 516B done
#1 DONE 0.0s

#2 [internal] load build definition from Dockerfile
#2 transferring dockerfile: 1.11kB done
#2 DONE 0.0s

#3 [internal] load metadata for docker.io/library/python:3.13-slim
#3 DONE 0.3s

#4 [internal] load .dockerignore
#4 transferring context: 157B done
#4 DONE 0.0s

#5 [1/6] FROM docker.io/library/python:3.13-slim@sha256:1b5c0692836eae9b028cc352d7146872f36939aa1fb0de24d3ef6df307b956c9
#5 resolve docker.io/library/python:3.13-slim@sha256:1b5c0692836eae9b028cc352d7146872f36939aa1fb0de24d3ef6df307b956c9 done
#5 DONE 0.0s

#6 [internal] load build context
#6 transferring context: 94B done
#6 DONE 0.0s

#7 [5/6] COPY app/app.py .
#7 CACHED

#8 [2/6] WORKDIR /app
#8 CACHED

#9 [4/6] RUN pip install -r requirements.txt
#9 CACHED

#10 [3/6] COPY app/requirements.txt .
#10 CACHED

#11 [6/6] RUN groupadd --system --gid 10001 app     && useradd --system --uid 10001 --gid app --no-create-home app     && mkdir -p /data     && chown app:app /data
#11 CACHED

#12 exporting to image
#12 exporting layers done
#12 exporting manifest sha256:24c7b9e1f9de535e980a9ce40857fc13c6a252ee996800b386a6898b8c8893cb done
#12 exporting config sha256:4fe4ed87520dff7c62d7dea634ea654f83172f948887bfe02968976024a684a3 done
#12 exporting attestation manifest sha256:83d67308cf59f5a47aa31dcd2365af3876600f8e0737bdd31596a07f757f41c3 done
#12 exporting manifest list sha256:16a15bfac4dab762584b6a05bcdb0d2ff5d76b61bef9e6e6ff62a5cb8e6095c8 done
#12 naming to docker.io/library/hw3-app:latest done
#12 unpacking to docker.io/library/hw3-app:latest done
#12 DONE 0.0s

#13 resolving provenance for metadata file
#13 DONE 0.0s
 Image hw3-app:latest Built 
 Network hw3-sqlite_default Creating 
 Volume hw3-sqlite_sqlite-data Creating 
 Volume hw3-sqlite_sqlite-data Created 
 Network hw3-sqlite_default Created 
 Container hw3-sqlite-app-1 Creating 
 Container hw3-sqlite-app-1 Created 
 Container hw3-sqlite-app-1 Starting 
 Container hw3-sqlite-app-1 Started 
 Container hw3-sqlite-app-1 Waiting 
 Container hw3-sqlite-app-1 Healthy 

$ curl -sS -X GET http://127.0.0.1:8080/
{"greeting": "Hello from Compose!", "count": 0, "hostname": "6c1ca45a6e59", "storage": "sqlite"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Hello from Compose!", "count": 1, "hostname": "6c1ca45a6e59", "storage": "sqlite"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Hello from Compose!", "count": 2, "hostname": "6c1ca45a6e59", "storage": "sqlite"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Hello from Compose!", "count": 3, "hostname": "6c1ca45a6e59", "storage": "sqlite"}
-> HTTP 200

$ docker compose -f compose.sqlite.yaml ps
NAME               IMAGE            COMMAND           SERVICE   CREATED         STATUS                   PORTS
hw3-sqlite-app-1   hw3-app:latest   "python app.py"   app       6 seconds ago   Up 5 seconds (healthy)   127.0.0.1:8080->8000/tcp

# id контейнера до: 6c1ca45a6e59e1aaf1c51d5a6c8fd56a2b22688f96cee34e6fe18cc8523fcb29

$ docker compose -f compose.sqlite.yaml down
 Container hw3-sqlite-app-1 Stopping 
 Container hw3-sqlite-app-1 Stopped 
 Container hw3-sqlite-app-1 Removing 
 Container hw3-sqlite-app-1 Removed 
 Network hw3-sqlite_default Removing 
 Network hw3-sqlite_default Removed 

$ docker volume ls --filter name=hw3-sqlite
DRIVER    VOLUME NAME
local     hw3-sqlite_sqlite-data

$ docker compose -f compose.sqlite.yaml up -d --wait
 Network hw3-sqlite_default Creating 
 Network hw3-sqlite_default Created 
 Container hw3-sqlite-app-1 Creating 
 Container hw3-sqlite-app-1 Created 
 Container hw3-sqlite-app-1 Starting 
 Container hw3-sqlite-app-1 Started 
 Container hw3-sqlite-app-1 Waiting 
 Container hw3-sqlite-app-1 Healthy 

# id контейнера после: 4b023916a700a1fb9a0b1239a8f9afb4e3a234b2a4f39b2c537b11cca3ffed53

$ curl -sS -X GET http://127.0.0.1:8080/
{"greeting": "Hello from Compose!", "count": 3, "hostname": "4b023916a700", "storage": "sqlite"}
-> HTTP 200

$ docker compose -f compose.sqlite.yaml logs app
app-1  | 2026-11-24 13:50:12,640 listening port=8000 storage=sqlite
app-1  | 2026-11-24 13:50:17,628 http 127.0.0.1 "GET /healthz HTTP/1.1" 200 -
app-1  | 2026-11-24 13:50:18,129 http 172.18.0.1 "GET / HTTP/1.1" 200 -

$ docker compose -f compose.sqlite.yaml down -v
 Container hw3-sqlite-app-1 Stopping 
 Container hw3-sqlite-app-1 Stopped 
 Container hw3-sqlite-app-1 Removing 
 Container hw3-sqlite-app-1 Removed 
 Volume hw3-sqlite_sqlite-data Removing 
 Network hw3-sqlite_default Removing 
 Volume hw3-sqlite_sqlite-data Removed 
 Network hw3-sqlite_default Removed 
```

## Уровень 8 — app + Redis: down/up, остановка и запуск Redis, ограничения

```text

$ docker compose -p hw3 up -d --build --wait
 Image redis:7.4-alpine Pulling 
 16cda2556898 Pulling fs layer 0B
 8fe75981dbac Pulling fs layer 0B
 e8978eba2bb2 Pulling fs layer 0B
 fea5b91588ca Pulling fs layer 0B
 54abef31ddd9 Pulling fs layer 0B
 fb602ba0b128 Pulling fs layer 0B
 4f4fb700ef54 Pulling fs layer 0B
 4f4fb700ef54 Download complete 0B
 16cda2556898 Download complete 0B
 8fe75981dbac Download complete 0B
 e8978eba2bb2 Download complete 0B
 fb602ba0b128 Download complete 0B
 a99ab7f50347 Download complete 0B
 54abef31ddd9 Downloading 1.049MB
 54abef31ddd9 Downloading 1.049MB
 54abef31ddd9 Downloading 1.049MB
 54abef31ddd9 Downloading 2.097MB
 54abef31ddd9 Downloading 2.097MB
 54abef31ddd9 Downloading 2.097MB
 54abef31ddd9 Downloading 3.146MB
 54abef31ddd9 Downloading 3.146MB
 54abef31ddd9 Downloading 3.146MB
 54abef31ddd9 Downloading 3.146MB
 54abef31ddd9 Downloading 3.146MB
 54abef31ddd9 Downloading 4.194MB
 4704a97c8705 Download complete 0B
 54abef31ddd9 Downloading 4.194MB
 54abef31ddd9 Downloading 4.194MB
 54abef31ddd9 Downloading 5.243MB
 54abef31ddd9 Downloading 5.243MB
 54abef31ddd9 Downloading 5.243MB
 54abef31ddd9 Downloading 5.243MB
 54abef31ddd9 Downloading 6.291MB
 54abef31ddd9 Downloading 6.291MB
 54abef31ddd9 Downloading 6.291MB
 54abef31ddd9 Downloading 7.34MB
 54abef31ddd9 Downloading 7.34MB
 54abef31ddd9 Downloading 7.34MB
 54abef31ddd9 Downloading 7.34MB
 54abef31ddd9 Downloading 7.34MB
 54abef31ddd9 Downloading 8.389MB
 54abef31ddd9 Downloading 8.389MB
 54abef31ddd9 Downloading 8.389MB
 54abef31ddd9 Downloading 9.437MB
 54abef31ddd9 Downloading 9.437MB
 54abef31ddd9 Downloading 9.437MB
 54abef31ddd9 Downloading 9.437MB
 54abef31ddd9 Downloading 9.437MB
 54abef31ddd9 Downloading 10.49MB
 54abef31ddd9 Downloading 10.49MB
 54abef31ddd9 Downloading 11.53MB
 54abef31ddd9 Downloading 11.53MB
 54abef31ddd9 Downloading 11.53MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 54abef31ddd9 Downloading 11.53MB
 54abef31ddd9 Downloading 11.53MB
 fea5b91588ca Downloading 1.049MB
 54abef31ddd9 Downloading 11.53MB
 fea5b91588ca Downloading 1.049MB
 54abef31ddd9 Download complete 0B
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 1.049MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 2.097MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Downloading 3.146MB
 fea5b91588ca Download complete 0B
 fea5b91588ca Extracting 1B
 fea5b91588ca Extracting 1B
 8fe75981dbac Extracting 1B
 fb602ba0b128 Pull complete 0B
 fea5b91588ca Pull complete 0B
 8fe75981dbac Pull complete 0B
 54abef31ddd9 Extracting 1B
 54abef31ddd9 Pull complete 0B
 4f4fb700ef54 Pull complete 0B
 16cda2556898 Pull complete 0B
 e8978eba2bb2 Pull complete 0B
 Image redis:7.4-alpine Pulled 
 Image hw3-app Building 
#1 [internal] load local bake definitions
#1 reading from stdin 502B done
#1 DONE 0.0s

#2 [internal] load build definition from Dockerfile
#2 transferring dockerfile: 1.11kB done
#2 DONE 0.0s

#3 [internal] load metadata for docker.io/library/python:3.13-slim
#3 DONE 0.9s

#4 [internal] load .dockerignore
#4 transferring context: 157B done
#4 DONE 0.0s

#5 [1/6] FROM docker.io/library/python:3.13-slim@sha256:1b5c0692836eae9b028cc352d7146872f36939aa1fb0de24d3ef6df307b956c9
#5 resolve docker.io/library/python:3.13-slim@sha256:1b5c0692836eae9b028cc352d7146872f36939aa1fb0de24d3ef6df307b956c9 done
#5 DONE 0.0s

#6 [internal] load build context
#6 transferring context: 94B done
#6 DONE 0.0s

#7 [4/6] RUN pip install -r requirements.txt
#7 CACHED

#8 [5/6] COPY app/app.py .
#8 CACHED

#9 [2/6] WORKDIR /app
#9 CACHED

#10 [3/6] COPY app/requirements.txt .
#10 CACHED

#11 [6/6] RUN groupadd --system --gid 10001 app     && useradd --system --uid 10001 --gid app --no-create-home app     && mkdir -p /data     && chown app:app /data
#11 CACHED

#12 exporting to image
#12 exporting layers done
#12 exporting manifest sha256:c74d4bb28629f5ebcea5c4cb6740b0925c48d7d41541f68189cd58c2694598e2 done
#12 exporting config sha256:f16726fa6f6ab09189600917dcc70aa2d97cb23ceaaa4b451506b76cac332ce2 done
#12 exporting attestation manifest sha256:2f8ad5123be6d7451b0b410c5b1469bf08dcd41076f6d31d2c7f46e0718bc096 done
#12 exporting manifest list sha256:46963f433a9271a189520d8890d9e93d1d4f4c07a0f0876f08f4e3b6e19b2a9a done
#12 naming to docker.io/library/hw3-app:latest done
#12 unpacking to docker.io/library/hw3-app:latest done
#12 DONE 0.0s

#13 resolving provenance for metadata file
#13 DONE 0.0s
 Image hw3-app Built 
 Network hw3_default Creating 
 Volume hw3_redis-data Creating 
 Volume hw3_redis-data Created 
 Network hw3_default Created 
 Container hw3-redis-1 Creating 
 Container hw3-redis-1 Created 
 Container hw3-app-1 Creating 
 Container hw3-app-1 Created 
 Container hw3-redis-1 Starting 
 Container hw3-redis-1 Started 
 Container hw3-redis-1 Waiting 
 Container hw3-redis-1 Healthy 
 Container hw3-app-1 Starting 
 Container hw3-app-1 Started 
 Container hw3-redis-1 Waiting 
 Container hw3-app-1 Waiting 
 Container hw3-redis-1 Healthy 
 Container hw3-app-1 Healthy 

$ docker compose -p hw3 ps
NAME          IMAGE              COMMAND                  SERVICE   CREATED          STATUS                    PORTS
hw3-app-1     hw3-app            "python app.py"          app       11 seconds ago   Up 5 seconds (healthy)    127.0.0.1:8080->8000/tcp
hw3-redis-1   redis:7.4-alpine   "docker-entrypoint.s…"   redis     11 seconds ago   Up 10 seconds (healthy)   6379/tcp

$ curl -sS -X GET http://127.0.0.1:8080/
{"greeting": "Hello from Compose!", "count": 0, "hostname": "2b5621bc40da", "storage": "redis"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Hello from Compose!", "count": 1, "hostname": "2b5621bc40da", "storage": "redis"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Hello from Compose!", "count": 2, "hostname": "2b5621bc40da", "storage": "redis"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Hello from Compose!", "count": 3, "hostname": "2b5621bc40da", "storage": "redis"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Hello from Compose!", "count": 4, "hostname": "2b5621bc40da", "storage": "redis"}
-> HTTP 200

# N = 4

$ docker compose -p hw3 down
 Container hw3-app-1 Stopping 
 Container hw3-app-1 Stopped 
 Container hw3-app-1 Removing 
 Container hw3-app-1 Removed 
 Container hw3-redis-1 Stopping 
 Container hw3-redis-1 Stopped 
 Container hw3-redis-1 Removing 
 Container hw3-redis-1 Removed 
 Network hw3_default Removing 
 Network hw3_default Removed 

$ docker compose -p hw3 up -d --wait
 Network hw3_default Creating 
 Network hw3_default Created 
 Container hw3-redis-1 Creating 
 Container hw3-redis-1 Created 
 Container hw3-app-1 Creating 
 Container hw3-app-1 Created 
 Container hw3-redis-1 Starting 
 Container hw3-redis-1 Started 
 Container hw3-redis-1 Waiting 
 Container hw3-redis-1 Healthy 
 Container hw3-app-1 Starting 
 Container hw3-app-1 Started 
 Container hw3-app-1 Waiting 
 Container hw3-redis-1 Waiting 
 Container hw3-redis-1 Healthy 
 Container hw3-app-1 Healthy 

$ curl -sS -X GET http://127.0.0.1:8080/
{"greeting": "Hello from Compose!", "count": 4, "hostname": "f22be9ea25d0", "storage": "redis"}
-> HTTP 200

$ docker compose -p hw3 stop redis
 Container hw3-redis-1 Stopping 
 Container hw3-redis-1 Stopped 

$ curl -sS -X GET http://127.0.0.1:8080/healthz
{"status": "alive"}
-> HTTP 200

$ curl -sS -X GET http://127.0.0.1:8080/readyz
{"error": "storage_unavailable"}
-> HTTP 503

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"error": "storage_unavailable"}
-> HTTP 503

$ curl -sS -X GET http://127.0.0.1:8080/
{"error": "storage_unavailable"}
-> HTTP 503

# app StartedAt до: 2026-11-24T13:50:57.939742714Z

$ docker compose -p hw3 start redis
 Container hw3-redis-1 Starting 
 Container hw3-redis-1 Started 

$ docker compose -p hw3 up -d --wait --no-recreate
 Container hw3-redis-1 Running 
 Container hw3-app-1 Running 
 Container hw3-redis-1 Waiting 
 Container hw3-redis-1 Healthy 
 Container hw3-redis-1 Waiting 
 Container hw3-app-1 Waiting 
 Container hw3-redis-1 Healthy 
 Container hw3-app-1 Healthy 

# app StartedAt после: 2026-11-24T13:50:57.939742714Z

$ curl -sS -X GET http://127.0.0.1:8080/readyz
{"status": "ready", "storage": "redis"}
-> HTTP 200

$ curl -sS -X GET http://127.0.0.1:8080/
{"greeting": "Hello from Compose!", "count": 4, "hostname": "f22be9ea25d0", "storage": "redis"}
-> HTTP 200

$ curl -sS -X POST http://127.0.0.1:8080/increment
{"greeting": "Hello from Compose!", "count": 5, "hostname": "f22be9ea25d0", "storage": "redis"}
-> HTTP 200

# --- ограничения уровня 10 ---

$ docker compose -p hw3 exec -T app id
uid=10001(app) gid=10001(app) groups=10001(app)

$ docker inspect -f ReadonlyRootfs={{.HostConfig.ReadonlyRootfs}} Memory={{.HostConfig.Memory}} NanoCpus={{.HostConfig.NanoCpus}} User={{.Config.User}} f22be9ea25d095548dc2b96631332c4406649f16c2c0dd4f986f5e75280ffc81
ReadonlyRootfs=true Memory=268435456 NanoCpus=1000000000 User=10001:10001

$ docker compose -p hw3 exec -T app sh -c touch /app/x 2>&1 || true
touch: cannot touch '/app/x': Read-only file system

$ docker inspect -f {{json .NetworkSettings.Ports}} d346a53ded359d7fcb33fe2d66de5bcaed141802a688a9c457b9aa37e07206eb
{"6379/tcp":null}

$ docker compose -p hw3 logs app
app-1  | 2026-11-24 13:50:58,186 listening port=8000 storage=redis
app-1  | 2026-11-24 13:51:03,076 http 127.0.0.1 "GET /healthz HTTP/1.1" 200 -
app-1  | 2026-11-24 13:51:03,529 http 172.18.0.1 "GET / HTTP/1.1" 200 -
app-1  | 2026-11-24 13:51:03,738 http 172.18.0.1 "GET /healthz HTTP/1.1" 200 -
app-1  | 2026-11-24 13:51:03,921 storage_unavailable: ConnectionError
app-1  | 2026-11-24 13:51:03,921 http 172.18.0.1 "GET /readyz HTTP/1.1" 503 -
app-1  | 2026-11-24 13:51:03,940 storage_unavailable: ConnectionError
app-1  | 2026-11-24 13:51:03,941 http 172.18.0.1 "POST /increment HTTP/1.1" 503 -
app-1  | 2026-11-24 13:51:03,958 storage_unavailable: ConnectionError
app-1  | 2026-11-24 13:51:03,958 http 172.18.0.1 "GET / HTTP/1.1" 503 -
app-1  | 2026-11-24 13:51:08,219 http 127.0.0.1 "GET /healthz HTTP/1.1" 200 -
app-1  | 2026-11-24 13:51:09,819 http 172.18.0.1 "GET /readyz HTTP/1.1" 200 -
app-1  | 2026-11-24 13:51:09,833 http 172.18.0.1 "GET / HTTP/1.1" 200 -
app-1  | 2026-11-24 13:51:09,845 http 172.18.0.1 "POST /increment HTTP/1.1" 200 -

$ docker compose -p hw3 down -v
 Container hw3-app-1 Stopping 
 Container hw3-app-1 Stopped 
 Container hw3-app-1 Removing 
 Container hw3-app-1 Removed 
 Container hw3-redis-1 Stopping 
 Container hw3-redis-1 Stopped 
 Container hw3-redis-1 Removing 
 Container hw3-redis-1 Removed 
 Volume hw3_redis-data Removing 
 Network hw3_default Removing 
 Volume hw3_redis-data Removed 
 Network hw3_default Removed 
```

## Уровень 10 — два запуска scripts/check.sh подряд

```text

########## запуск 1 ##########
[16:51:14] [1-up] === Запуск тестового проекта hw3check-20261124165114-9015 ===
 Image hw3check-20261124165114-9015-app Building 
 Image hw3check-20261124165114-9015-app Built 
 Network hw3check-20261124165114-9015_default Creating 
 Volume hw3check-20261124165114-9015_redis-data Creating 
 Volume hw3check-20261124165114-9015_redis-data Created 
 Network hw3check-20261124165114-9015_default Created 
 Container hw3check-20261124165114-9015-redis-1 Creating 
 Container hw3check-20261124165114-9015-redis-1 Created 
 Container hw3check-20261124165114-9015-app-1 Creating 
 Container hw3check-20261124165114-9015-app-1 Created 
 Container hw3check-20261124165114-9015-redis-1 Starting 
 Container hw3check-20261124165114-9015-redis-1 Started 
 Container hw3check-20261124165114-9015-redis-1 Waiting 
 Container hw3check-20261124165114-9015-redis-1 Healthy 
 Container hw3check-20261124165114-9015-app-1 Starting 
 Container hw3check-20261124165114-9015-app-1 Started 
 Container hw3check-20261124165114-9015-app-1 Waiting 
 Container hw3check-20261124165114-9015-redis-1 Waiting 
 Container hw3check-20261124165114-9015-redis-1 Healthy 
 Container hw3check-20261124165114-9015-app-1 Healthy 
[16:51:26] [1-up] готово: приложение готово (/readyz 200)
[16:51:26] [2-counter] === Проверка счётчика: 0, затем 5 POST ===
[16:51:26] [2-counter] GET / -> count=0 (ok)
[16:51:26] [2-counter] POST /increment -> count=1 (ok)
[16:51:27] [2-counter] POST /increment -> count=2 (ok)
[16:51:27] [2-counter] POST /increment -> count=3 (ok)
[16:51:27] [2-counter] POST /increment -> count=4 (ok)
[16:51:27] [2-counter] POST /increment -> count=5 (ok)
[16:51:27] [2-counter] GET / -> count=5 (ok)
[16:51:27] [3-recreate-app] === Пересоздание контейнера app ===
 Container hw3check-20261124165114-9015-app-1 Recreate 
 Container hw3check-20261124165114-9015-app-1 Recreated 
 Container hw3check-20261124165114-9015-app-1 Starting 
 Container hw3check-20261124165114-9015-app-1 Started 
 Container hw3check-20261124165114-9015-app-1 Waiting 
 Container hw3check-20261124165114-9015-app-1 Healthy 
[16:51:36] [3-recreate-app] app: f9ca768ed8f7 -> 502324aa76a0
[16:51:36] [3-recreate-app] готово: приложение готово после пересоздания
[16:51:36] [3-recreate-app] GET / -> count=5 (ok)
[16:51:36] [4-redis-outage] === Остановка Redis ===
 Container hw3check-20261124165114-9015-redis-1 Stopping 
 Container hw3check-20261124165114-9015-redis-1 Stopped 
[16:51:36] [4-redis-outage] GET /healthz -> HTTP 200 (ok)
[16:51:36] [4-redis-outage] GET /readyz -> HTTP 503 (ok)
[16:51:36] [4-redis-outage] POST /increment -> HTTP 503 (ok)
[16:51:36] [4-redis-restore] === Запуск Redis без перезапуска app ===
 Container hw3check-20261124165114-9015-redis-1 Starting 
 Container hw3check-20261124165114-9015-redis-1 Started 
[16:51:42] [4-redis-restore] готово: redis healthy
[16:51:42] [4-redis-restore] готово: приложение снова готово
[16:51:42] [4-redis-restore] GET / -> count=5 (ok)
[16:51:42] [4-redis-restore] POST /increment -> count=6 (ok)
[16:51:42] [5-backup] === Согласованная резервная копия данных Redis ===
 Container hw3check-20261124165114-9015-app-1 Stopping 
 Container hw3check-20261124165114-9015-app-1 Stopped 
 Container hw3check-20261124165114-9015-redis-1 Stopping 
 Container hw3check-20261124165114-9015-redis-1 Stopped 
[16:51:46] [5-backup] бэкап: /Users/maksim11/missing_semestr_hw3/backups/hw3check-20261124165114-9015-redis-data.tar.gz (     485 байт)
[16:51:46] [5-backup] содержимое:
    drwxr-xr-x  0 redis  redis       0 Nov 24 16:51 ./
    -rw-------  0 redis  redis     115 Nov 24 16:51 ./dump.rdb
    drwx------  0 redis  redis       0 Nov 24 16:51 ./appendonlydir/
    -rw-------  0 redis  redis     328 Nov 24 16:51 ./appendonlydir/appendonly.aof.1.incr.aof
    -rw-------  0 redis  redis      89 Nov 24 16:51 ./appendonlydir/appendonly.aof.1.base.rdb
    -rw-------  0 redis  redis      88 Nov 24 16:51 ./appendonlydir/appendonly.aof.manifest
[16:51:46] [6-down] === docker compose down -v ===
 Container hw3check-20261124165114-9015-app-1 Stopping 
 Container hw3check-20261124165114-9015-app-1 Stopped 
 Container hw3check-20261124165114-9015-app-1 Removing 
 Container hw3check-20261124165114-9015-app-1 Removed 
 Container hw3check-20261124165114-9015-redis-1 Stopping 
 Container hw3check-20261124165114-9015-redis-1 Stopped 
 Container hw3check-20261124165114-9015-redis-1 Removing 
 Container hw3check-20261124165114-9015-redis-1 Removed 
 Volume hw3check-20261124165114-9015_redis-data Removing 
 Network hw3check-20261124165114-9015_default Removing 
 Volume hw3check-20261124165114-9015_redis-data Removed 
 Image hw3check-20261124165114-9015-app:latest Removing 
 Image hw3check-20261124165114-9015-app:latest Removed 
 Network hw3check-20261124165114-9015_default Removed 
[16:51:46] [done] ВСЕ ПРОВЕРКИ ПРОЙДЕНЫ: N=5, итоговый count=6, бэкап /Users/maksim11/missing_semestr_hw3/backups/hw3check-20261124165114-9015-redis-data.tar.gz

########## запуск 2 ##########
[16:51:46] [1-up] === Запуск тестового проекта hw3check-20261124165146-9374 ===
 Image hw3check-20261124165146-9374-app Building 
 Image hw3check-20261124165146-9374-app Built 
 Network hw3check-20261124165146-9374_default Creating 
 Volume hw3check-20261124165146-9374_redis-data Creating 
 Volume hw3check-20261124165146-9374_redis-data Created 
 Network hw3check-20261124165146-9374_default Created 
 Container hw3check-20261124165146-9374-redis-1 Creating 
 Container hw3check-20261124165146-9374-redis-1 Created 
 Container hw3check-20261124165146-9374-app-1 Creating 
 Container hw3check-20261124165146-9374-app-1 Created 
 Container hw3check-20261124165146-9374-redis-1 Starting 
 Container hw3check-20261124165146-9374-redis-1 Started 
 Container hw3check-20261124165146-9374-redis-1 Waiting 
 Container hw3check-20261124165146-9374-redis-1 Healthy 
 Container hw3check-20261124165146-9374-app-1 Starting 
 Container hw3check-20261124165146-9374-app-1 Started 
 Container hw3check-20261124165146-9374-redis-1 Waiting 
 Container hw3check-20261124165146-9374-app-1 Waiting 
 Container hw3check-20261124165146-9374-redis-1 Healthy 
 Container hw3check-20261124165146-9374-app-1 Healthy 
[16:51:58] [1-up] готово: приложение готово (/readyz 200)
[16:51:58] [2-counter] === Проверка счётчика: 0, затем 5 POST ===
[16:51:58] [2-counter] GET / -> count=0 (ok)
[16:51:58] [2-counter] POST /increment -> count=1 (ok)
[16:51:58] [2-counter] POST /increment -> count=2 (ok)
[16:51:58] [2-counter] POST /increment -> count=3 (ok)
[16:51:58] [2-counter] POST /increment -> count=4 (ok)
[16:51:58] [2-counter] POST /increment -> count=5 (ok)
[16:51:58] [2-counter] GET / -> count=5 (ok)
[16:51:58] [3-recreate-app] === Пересоздание контейнера app ===
 Container hw3check-20261124165146-9374-app-1 Recreate 
 Container hw3check-20261124165146-9374-app-1 Recreated 
 Container hw3check-20261124165146-9374-app-1 Starting 
 Container hw3check-20261124165146-9374-app-1 Started 
 Container hw3check-20261124165146-9374-app-1 Waiting 
 Container hw3check-20261124165146-9374-app-1 Healthy 
[16:52:07] [3-recreate-app] app: a4137c4c0ca8 -> 03fd73e52334
[16:52:07] [3-recreate-app] готово: приложение готово после пересоздания
[16:52:07] [3-recreate-app] GET / -> count=5 (ok)
[16:52:07] [4-redis-outage] === Остановка Redis ===
 Container hw3check-20261124165146-9374-redis-1 Stopping 
 Container hw3check-20261124165146-9374-redis-1 Stopped 
[16:52:08] [4-redis-outage] GET /healthz -> HTTP 200 (ok)
[16:52:08] [4-redis-outage] GET /readyz -> HTTP 503 (ok)
[16:52:08] [4-redis-outage] POST /increment -> HTTP 503 (ok)
[16:52:08] [4-redis-restore] === Запуск Redis без перезапуска app ===
 Container hw3check-20261124165146-9374-redis-1 Starting 
 Container hw3check-20261124165146-9374-redis-1 Started 
[16:52:13] [4-redis-restore] готово: redis healthy
[16:52:14] [4-redis-restore] готово: приложение снова готово
[16:52:14] [4-redis-restore] GET / -> count=5 (ok)
[16:52:14] [4-redis-restore] POST /increment -> count=6 (ok)
[16:52:14] [5-backup] === Согласованная резервная копия данных Redis ===
 Container hw3check-20261124165146-9374-app-1 Stopping 
 Container hw3check-20261124165146-9374-app-1 Stopped 
 Container hw3check-20261124165146-9374-redis-1 Stopping 
 Container hw3check-20261124165146-9374-redis-1 Stopped 
[16:52:17] [5-backup] бэкап: /Users/maksim11/missing_semestr_hw3/backups/hw3check-20261124165146-9374-redis-data.tar.gz (     489 байт)
[16:52:17] [5-backup] содержимое:
    drwxr-xr-x  0 redis  redis       0 Nov 24 16:52 ./
    -rw-------  0 redis  redis     115 Nov 24 16:52 ./dump.rdb
    drwx------  0 redis  redis       0 Nov 24 16:51 ./appendonlydir/
    -rw-------  0 redis  redis     328 Nov 24 16:52 ./appendonlydir/appendonly.aof.1.incr.aof
    -rw-------  0 redis  redis      89 Nov 24 16:51 ./appendonlydir/appendonly.aof.1.base.rdb
    -rw-------  0 redis  redis      88 Nov 24 16:51 ./appendonlydir/appendonly.aof.manifest
[16:52:17] [6-down] === docker compose down -v ===
 Container hw3check-20261124165146-9374-app-1 Stopping 
 Container hw3check-20261124165146-9374-app-1 Stopped 
 Container hw3check-20261124165146-9374-app-1 Removing 
 Container hw3check-20261124165146-9374-app-1 Removed 
 Container hw3check-20261124165146-9374-redis-1 Stopping 
 Container hw3check-20261124165146-9374-redis-1 Stopped 
 Container hw3check-20261124165146-9374-redis-1 Removing 
 Container hw3check-20261124165146-9374-redis-1 Removed 
 Volume hw3check-20261124165146-9374_redis-data Removing 
 Network hw3check-20261124165146-9374_default Removing 
 Volume hw3check-20261124165146-9374_redis-data Removed 
 Image hw3check-20261124165146-9374-app:latest Removing 
 Image hw3check-20261124165146-9374-app:latest Removed 
 Network hw3check-20261124165146-9374_default Removed 
[16:52:17] [done] ВСЕ ПРОВЕРКИ ПРОЙДЕНЫ: N=5, итоговый count=6, бэкап /Users/maksim11/missing_semestr_hw3/backups/hw3check-20261124165146-9374-redis-data.tar.gz
```
