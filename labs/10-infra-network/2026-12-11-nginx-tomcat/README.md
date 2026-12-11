# nginx(웹서버) + Tomcat(WAS) 분리 실습

TIL: [10-infra-network/2026-12-11-nginx-tomcat.md](../../../10-infra-network/2026-12-11-nginx-tomcat.md)

## 구성

```
내 PC (curl) ──8080──▶ nginx 컨테이너 :80 ──┬─ /static/*  → 디스크에서 바로 응답
                                           └─ /*         → proxy_pass → tomcat 컨테이너 :8080 (외부 포트 없음)
```

| 파일 | 역할 |
|---|---|
| `docker-compose.yml` | nginx, tomcat 두 컨테이너. tomcat은 포트를 열지 않음 |
| `nginx.conf` | 정적/동적 분기 + 리버스 프록시 설정 |
| `static/hello.txt` | nginx가 직접 주는 정적 파일 |
| `webapp/index.jsp` | Tomcat이 매번 새로 만드는 동적 응답 (현재 시각, 접속 IP 출력) |

## 실행 (Docker Desktop 필요)

```bash
docker compose up -d
docker compose ps                      # 두 컨테이너 모두 running 확인 (Tomcat 기동 5~10초)
```

## 확인 1. 정적 vs 동적은 누가 처리했나

```bash
curl -i http://localhost:8080/static/hello.txt   # X-Handled-By: nginx-static
curl -i http://localhost:8080/                   # X-Handled-By: tomcat-via-nginx, now= 값이 매번 바뀜
```

두 응답 모두 `Server: nginx`입니다. 클라이언트는 언제나 nginx하고만 대화하고, 뒤에 Tomcat이 있는지는 모릅니다.
그래서 처리 주체를 구분하려고 `X-Handled-By` 헤더를 일부러 붙였습니다.

## 확인 2. Tomcat은 누가 요청했다고 생각하나

`/` 응답 본문의 두 값을 비교합니다.

- `remoteAddr` = nginx 컨테이너 IP (Tomcat 입장에서 요청자는 nginx)
- `X-Forwarded-For` = 원래 클라이언트 IP (nginx가 헤더로 전달해 준 값)

`proxy_set_header X-Forwarded-For ...` 줄을 지우고 `docker compose restart nginx` 후 다시 요청하면 `null`이 됩니다.
실무에서 "로그에 사용자 IP가 전부 같은 IP로 찍힌다"는 문제의 원인이 이것입니다.

## 확인 3. Tomcat에 직접 접근할 수 있나

```bash
curl -m 3 http://localhost:8081/     # 실패 (연결 거부). tomcat은 ports를 열지 않았기 때문
```

## 확인 4. Tomcat이 죽으면

```bash
docker compose stop tomcat
curl -i http://localhost:8080/                   # 502 Bad Gateway 또는 504 Gateway Time-out
curl -i http://localhost:8080/static/hello.txt   # 여전히 200
docker compose logs nginx | grep error           # "while connecting to upstream" 원인 확인
docker compose start tomcat
```

- 502: nginx가 Tomcat에 연결을 시도했는데 바로 거절당하거나 경로가 없을 때
- 504: 연결 또는 응답을 기다리다 시간 초과 (`proxy_connect_timeout 3s`로 3초로 줄여 둠. 기본값은 60초)
- 어느 쪽이 나오는지는 환경에 따라 다릅니다. 핵심은 "nginx는 살아 있고 그 뒤(upstream)가 문제"라는 뜻이라는 점

## 정리

```bash
docker compose down
```
