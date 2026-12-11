# TIL (Today I Learned)

공간정보 SI 개발자가 AX / LLM 엔지니어로 전환하며 하루에 주제 하나씩 기록하는 학습 저장소입니다.
매일 질문 하나에 답하는 TIL을 쓰고, 실행 가능한 코드는 `labs/`에 둡니다. 주말에는 그 주의 TIL 하나를 기술 블로그 글로 확장합니다.

## 로드맵 진척표

| # | 카테고리 | 다루는 내용 | TIL 수 | 상태 |
|---|---|---|---|---|
| 01 | [Python](./01-python) | asyncio, 타입힌트, pydantic | 0 | ⬜ 예정 |
| 02 | [LLM API](./02-llm-api) | API 호출, 스트리밍, function calling | 0 | ⬜ 예정 |
| 03 | [Prompt](./03-prompt) | 프롬프트 설계, structured output | 0 | ⬜ 예정 |
| 04 | [RAG](./04-rag) | 청킹, 임베딩, 리트리벌, 리랭킹 | 0 | ⬜ 예정 |
| 05 | [Vector DB](./05-vectordb) | pgvector, Chroma, Qdrant | 0 | ⬜ 예정 |
| 06 | [Eval](./06-eval) | RAG 평가, LLM-as-judge | 0 | ⬜ 예정 |
| 07 | [Agent](./07-agent) | tool use, LangGraph, MCP | 0 | ⬜ 예정 |
| 08 | [Serving](./08-serving) | FastAPI, Docker, k8s, vLLM | 0 | ⬜ 예정 |
| 09 | [GeoAI](./09-geoai) | 공간정보·탄소·디지털트윈 × LLM | 0 | ⬜ 예정 |
| 10 | [Infra·Network](./10-infra-network) | 웹서버·WAS, 프록시, IP·NAT, DNS, TLS, VPN | 1 | 🟨 진행중 |
| 99 | [기타](./99-etc) | git, linux 등 | 0 | - |

상태: ⬜ 예정 · 🟨 진행중 · ✅ 완료

## 최근 TIL

<!-- 최신 10개만 유지 (최신이 위) -->
| 날짜 | 카테고리 | 제목 | 실습 |
|---|---|---|---|
| 2026-12-11 | 10-infra-network | [웹서버(nginx)와 WAS(Tomcat)는 왜 나눠서 쓸까?](./10-infra-network/2026-12-11-nginx-tomcat.md) | [lab](./labs/10-infra-network/2026-12-11-nginx-tomcat) |

## 블로그

주말에 TIL을 확장해 쓴 글 목록은 [blog/published.md](./blog/published.md)에 있습니다.

## 작성 규칙

| 항목 | 규칙 |
|---|---|
| 파일명 | `카테고리/YYYY-MM-DD-주제.md` (주제는 영문 kebab-case) 예: `04-rag/2026-12-10-chunk-size.md` |
| 범위 | 하루 1주제. "질문 하나에 답할 수 있는 크기"까지 |
| 코드 | 10줄 이하는 본문에, 실행 가능한 코드는 `labs/카테고리/YYYY-MM-DD-주제/`에 두고 링크 |
| 커밋 | `til(rag): 청크 크기별 검색 정확도 비교` · `lab(rag): 청크 실험 코드` · `blog: RAG 청킹 전략 초안` · `docs: README 갱신` |
| 템플릿 | [templates/til.md](./templates/til.md), [templates/blog.md](./templates/blog.md) |
| 데이터 | 공개 데이터(공공데이터포털, 산림청 공개 자료 등)만 사용. 회사 코드·데이터·내부 자료는 올리지 않음 |
