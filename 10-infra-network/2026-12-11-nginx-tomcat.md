# 웹서버(nginx)와 WAS(Tomcat)는 왜 나눠서 쓸까?

- 날짜: 2026-12-11 (금)
- 카테고리: 10-infra-network
- 실습 코드: [labs/10-infra-network/2026-12-11-nginx-tomcat](../labs/10-infra-network/2026-12-11-nginx-tomcat)

## 오늘의 질문

요청 하나가 nginx를 거쳐 Tomcat까지 갔다 오는 걸 직접 확인하고, "정적은 nginx, 동적은 Tomcat"이 실제로 그렇게 동작하는지 증명할 수 있을까?

## 핵심 정리 (3~5줄)

- **웹서버(nginx)**: 파일을 그대로 돌려주는 일(HTML, JS, 이미지, 타일)과 요청을 다른 서버로 넘기는 일(리버스 프록시)에 특화. 적은 메모리로 동시 연결을 많이 받음
- **WAS(Tomcat)**: 요청마다 Java 코드를 실행해 결과를 새로 만드는 서버(로그인, DB 조회, 통계). 대신 스레드·메모리 비용이 큼
- **나누는 이유 4가지**: ① 정적 파일을 WAS까지 보내지 않아 WAS 자원 절약 ② WAS를 외부에 노출하지 않음(보안, 내부망 배치) ③ nginx 한 곳에서 여러 WAS로 분산·무중단 교체(로드밸런싱) ④ HTTPS 인증서·접근 제어·로그를 nginx 한 곳에서 관리
- **리버스 프록시의 대가**: Tomcat 입장에서 요청자는 nginx가 되므로, 원래 사용자 IP는 `X-Forwarded-For` 헤더로 따로 넘겨야 함
- **502/504**: nginx는 살아 있는데 그 뒤(upstream, 여기서는 Tomcat)에 연결이 안 된다는 뜻

## 실습 / 결과

<!-- 실습 README의 확인 1~4를 실행하고, 내 PC에서 나온 출력을 그대로 붙인 뒤 한 줄씩 의미를 적는다 -->

| 요청 | 처리 주체 (X-Handled-By) | 상태 코드 | 비고 |
|---|---|---|---|
| `/static/hello.txt` | | | |
| `/` | | | `now` 값이 매번 바뀌는지 |
| `localhost:8081` 직접 접근 | - | | |
| Tomcat 중지 후 `/` | | | 502인지 504인지 |
| Tomcat 중지 후 `/static/hello.txt` | | | |

- `remoteAddr` = ( ) / `X-Forwarded-For` = ( ) → 왜 다른가:

## 막힌 점과 해결

<!-- 예상 포인트 (해당 없으면 지우기)
- 두 응답 모두 Server: nginx로 나와서 누가 처리했는지 구분이 안 됨 → add_header로 직접 표시
- Tomcat 기본 예제(/examples)는 403 → 요청이 localhost가 아니라 nginx IP에서 오기 때문(예제 앱이 localhost만 허용)
- Tomcat을 멈췄을 때 응답이 60초 걸림 → proxy_connect_timeout 기본값이 60초
-->

## 실무 연결

<!-- 회사·고객사 정보 없이 일반화해서 1~2줄. 예시:
- 외부망 nginx가 내부망 Tomcat으로 요청을 넘기는 구조로 운영 서버를 직접 배포해 왔고, 오늘 실습으로 그 구조에서 정적/동적 분기와 502 원인을 직접 재현해 확인했다.
- LLM 서빙도 같은 구조: nginx(또는 쿠버네티스 Ingress) 뒤에 FastAPI·vLLM을 두고, 스트리밍 응답이면 proxy_buffering off 같은 설정을 추가로 다룬다. -->

## 참고 자료

- nginx 공식 문서: [ngx_http_proxy_module](https://nginx.org/en/docs/http/ngx_http_proxy_module.html)
- Tomcat 공식 Docker 이미지: [hub.docker.com/_/tomcat](https://hub.docker.com/_/tomcat)

## 블로그 후보 여부: [ ]
