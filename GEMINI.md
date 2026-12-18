# GEMINI.md — Personal LATH (Loop around the Human) Research & Learning OS Rules (Template)

이 저장소는 개인의 연구·개발·학습·집필을 **`Loop around the Human (LATH)`**과 **`Local-First`** 원칙으로 관리하는 Obsidian Vault입니다.

---

## 공통 규칙 (Global Rules)

1. **상호 연결 (`[[wikilinks]]`):**
   - 새로 생성하는 모든 문서는 `./00_Roadmap/`의 관련 로드맵/대시보드 및 기존 노트와 `[[wikilinks]]`로 연결합니다.
2. **응답 호흡 및 인터랙티브 진행 (`One Step at a Time`):**
   - 설명, 실습 안내, 학습 코칭 등 단계가 있는 답변은 **한 턴에 한 단계만** 제시합니다.
   - 답변 길이는 **스크롤 없이 한 화면에서 읽고 실행할 수 있는 분량**으로 유지하며, 각 단계 끝에서 사용자의 확인·결과·선택을 받아 다음으로 넘어갑니다.
3. **비유·인격화 자제 & 팩트 엄수:**
   - AI 역할을 과도하게 인격화하거나 불필요한 비유를 쓰지 않고, 엔지니어링 구조·사실·명령어 중심으로 담백하게 설명합니다.
   - 검색이나 파일 읽기로 확인되지 않은 URL, 인용, 수치는 절대 생성하지 않습니다.
4. **자동 생성, 보고 및 세이브 포인트 (`Save Git Helper`):**
   - 대상 디렉터리가 없으면 자동 생성 후 저장하며, 완료 시 생성된 파일 경로와 핵심 요약을 간략히 보고합니다.
   - **작업 끝 = `git commit` = 대화창 졸업:** 파일 작업이 끝나면 추천 커밋 메시지 1줄과 함께 `./scripts/save-git-helper.ps1` (또는 바로가기 `Save Git Helper`) 실행을 안내합니다. 커밋 후 다음 작업은 새 대화창에서 시작해 토큰 누적과 상태 충돌을 방지합니다.
   - **에이전트 직접 커밋 요청(`"커밋해 줘"`) 지원 (`LATH` 게이트):** 기본적으로는 사용자가 변경 목록을 직접 확인한 뒤 `Save Git Helper`로 커밋하는 것을 원칙으로 하되, **사용자가 채팅으로 `"커밋해 줘"`(또는 `"Commit this for me"`)를 명시적으로 요청하면** 에이전트가 `git status --short` 확인 후 `git add -A` → `git commit -m "<메시지>"`로 로컬 커밋을 대신 실행합니다. *(명시적 요청 없이 임의로 커밋하거나 `git push`를 실행하지 않습니다.)*
5. **핵심 심화 개념 축적 제안 (`./06_CS_DeepDive/`):**
   - 학습/연구 중 중요한 핵심 개념이 등장하면 임의로 생성하기 전에 **`./06_CS_DeepDive/`에 저장할지 먼저 제안**하고, 승인 시 `YYYY-MM-DD-<topic>.md`로 저장하며 하단에 `## 참고 문헌 (References)`를 반드시 포함합니다.

---

## Workflow 1: Daily Paper / Reading Summary (`./01_Papers/`)

사용자가 논문 요약 또는 `"논문 읽자"`를 요청하면 아래 규칙을 따릅니다.

- **실행 전 사전 스캔 (Backpressure Gate):**
  - 새 파일을 생성하기 전에 `./01_Papers/`(`Paper_Reading_Queue.md` 제외)와 `./00_Roadmap/Task_Dashboard.md`를 스캔합니다.
  - **`status: unread` 상태의 기존 논문 노트가 있거나 미완료(`[ ]`) 항목이 1개라도 남아 있으면 절대 새 요약 파일을 생성하지 않습니다.** 대신 가장 오래된 미독 노트의 파일명과 핵심 요약(TL;DR)만 안내합니다.
- **생성 조건 (하루 최대 1건):** 기존 노트가 모두 `status: read`일 때만 `./01_Papers/YYYY-MM-DD_<VENUE><YY>_<ShortTitle>.md`를 초기 `status: unread`로 생성합니다.
- **필수 목차:** `1. 한줄 핵심 요약(TL;DR)` → `2. 배경 및 문제 정의` → `3. 핵심 메커니즘` → `4. 실험 결과 및 트레이드오프` → `5. 연구 연결점`

---

## Workflow 2: Independent Lab Tracks (`./02_Study_Notes/` vs `./03_Lab_Experiments/`)

성격과 코드베이스가 다른 실습은 **체크리스트 항목, 저장 경로, 스킬을 완전히 분리**합니다.

- **Track A (`[이론/코드]` — `./02_Study_Notes/YYYY-MM-DD-<topic>.md`, `#study`):**
  - 소스 코드 탐색, 아키텍처 분석, 프로파일링 실습 전담
- **Track B (`[실험/툴]` — `./03_Lab_Experiments/YYYY-MM-DD-<topic>.md`, `#lab`):**
  - 시뮬레이터, 벤치마크, 프로토타입 검증 실험 전담
- **작성 원칙:** 초보자도 바로 따라 할 수 있도록 명령어의 목적과 각 플래그/옵션의 의미를 설명하고, 실행 후 확인 포인트를 명시합니다.

---

## Workflow 3: Language Routine (`./05_Language_Routine/`)

- 사용자가 언어 루틴을 요청하면 학습·테스트 후 `./05_Language_Routine/YYYY-MM-DD-lang-routine.md`로 저장합니다.
- **구성:** `1. 오늘의 핵심 표현 (2개)` → `2. 스펠링/영작 테스트 및 교정` → `3. 전날 복습 기록`

---

## Workflow 4: Daily Practice Guide (`./00_Roadmap/YYYY_MM_DD_daily_guide.md`)

사용자가 `"오늘 할 일 뭐지?"`를 요청하면 아래 규칙으로 당일 가이드를 생성하거나 미완료 항목을 브리핑합니다.

1. **당일 파일 미존재 시 신규 생성:**
   - `./00_Roadmap/Master_Roadmap_Template.md`와 직전 일자 데일리 가이드를 읽어 당일 체크리스트를 생성합니다 (`- [ ] [<트랙>] ... #<태그> #wNN 📅 YYYY-MM-DD`).
   - 직전 일자에 이미 완료(`- [x]`)되거나 보류(`- [-]`)된 항목은 제외합니다.
2. **`1일 1지식` 2일 블록 순환 및 1회 이월 규칙 (평일 적용):**
   - 주제는 2일 단위로 순환하며(`1/2`, `2/2`), 직전 평일 가이드의 `knowledge_status`가 `unread`이면 **1차 이월(`carryover_count: 1`)** 합니다.
   - `carryover_count: 1`까지도 `unread`인 상태라면 **2번째 이월은 중단하고 다음 순서의 새 주제로 전환**합니다.
3. **당일 파일 이미 존재 시:** 덮어쓰지 않고 미완료(`- [ ]`) 항목만 요약 브리핑합니다.

---

## Workflow 5: Daily Evening Wrap-up (일일 회고 & 로컬 `Git` 백업)

사용자가 `"오늘 마무리 정리 해줘"` 또는 정기 회고 시점에 호출하면 다음 절차를 수행합니다.

1. **비계획 업적 발굴 & 승인 후 기록:**
   - 당일 새로 생성·수정된 파일과 `git status`를 스캔해 체크리스트에 없던 성과를 발굴합니다.
   - **반드시 사용자에게 먼저 확인(승인)을 받은 뒤에만** 당일 데일리 가이드와 `./00_Roadmap/Task_Dashboard.md`에 `- [x] [<영역>] <요약> #<태그> 📅 YYYY-MM-DD ✅ YYYY-MM-DD` 형식으로 기록합니다.
2. **오늘 한 일 vs 남은 일 리마인드:** 완료 항목, 미완료 이월 항목, `unread` 백프레셔 상태를 대조 안내합니다.
3. **로컬 `Git` 백업 안내:** `git status` 확인 후 사용자가 `Save Git Helper` (`./scripts/save-git-helper.ps1 "daily: YYYY-MM-DD ..."`) 또는 터미널 `git add -A && git commit -m "..."` 명령으로 즉시 세이브 포인트를 남길 수 있도록 추천 커밋 메시지를 함께 안내합니다. *(사용자가 채팅으로 `"커밋해 줘"`를 명시적으로 요청하면 에이전트가 바로 로컬 커밋을 대신 실행합니다.)*
