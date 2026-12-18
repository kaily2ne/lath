> **Language:** 한국어 | [English](./README_EN.md)

# Local-First `LATH` AI Research & Self-Management OS (`GEMINI.md` + `Obsidian` + `Git`)

> **프롬프트 몇 줄이 아니라, `Loop around the Human (LATH)` · `Backpressure` · `Context Engineering`으로 개인 학습과 연구를 시스템화하는 로컬 템플릿**

이 저장소는 혼자 연구·개발·학습을 이어가는 1인 연구자, 엔지니어, 자기개발자를 위한 **개인용 학습·연구 운영체제 템플릿**입니다.
단발성 채팅이나 무검증 `Vibe Coding`, 그리고 AI 파이프라인 안에 사람이 끼어드는 수동적 `HITL`과 달리, **사람이 중심에 서고 에이전트·스케줄링·백프레셔 루프가 사람 주위를 도는 `Loop around the Human (LATH)` 구조**로 설계되었습니다.

---

## 왜 이렇게 설계했는가? (Motivation)

혼자 장기간 연구·학습을 진행할 때 흔히 부딪히는 3가지 문제를 해결하기 위해 설계되었습니다:
1. **산출물 부재:** 머리로만 공부하면 결과물이 남지 않음 → 모든 산출물을 로컬 `.md` 파일과 `Git` 커밋으로 영속화
2. **점검 대상 부재:** 보고할 곳이 없으면 실행력이 떨어짐 → 일일 체크리스트, `21:00` 마감 회고, 주간 점검 루프 구축
3. **결정 피로:** 매일 아침 *"오늘 무엇을 해야 하는가"*를 고르는 것 자체가 노동 → 로드맵과 전일 미완료를 기반으로 매일 할 일을 자동 생성

---

## 핵심 아키텍처 (4계층)

![Local-First LATH Research OS — 개념 · 제어 아키텍처](./00_Roadmap/assets/Public_Workflow_01_Conceptual_View.png)

> **아키텍처 상세 뷰 (PNG 2종):** [View 1: 개념 · 제어 뷰 (KR)](./00_Roadmap/assets/Public_Workflow_01_Conceptual_View.png) | [View 2: 구현 · Vault 뷰 (KR)](./00_Roadmap/assets/Public_Workflow_02_Implementation_View.png) | [English Diagrams](./00_Roadmap/Workflow_Diagram.md)

```mermaid
flowchart TB
  A["1. 기준선 & 목표 (00_Roadmap/)"] --> B["2. 일일 자동 배급 (GEMINI.md + 09_skills/)"]
  B --> C["3. 로컬 영속화 (Obsidian .md + [[wikilinks]])"]
  C --> D["4. 제어 & 형상 관리 (Backpressure · 퀴즈 검증 · Git)"]
  D --> A
```

1. **원칙 — `LATH` (Loop around the Human):** AI 루프의 부속(`HITL`)이 아니라 사람이 주도권을 쥐고 루프의 규칙까지 직접 깎아 나간다. AI가 요약을 쏟아내더라도 *내 머리에 들어오지 않으면 아는 척만 하게 된다.* 1턴 1단계(`One Step at a Time`)와 퀴즈 기반 역검증을 강제한다.
2. **인풋 폭주 방지 (`Backpressure`):** 기존 논문·노트에 `status: unread`나 미완료(`[ ]`)가 1개라도 남으면, 에이전트가 신규 요약 파일 생성을 자동 차단한다.
3. **데이터 주권 (`Local-First`):** 외부 클라우드 SaaS 없이 순수 로컬 Markdown + 로컬 `Git`으로 운영한다. *(단일 기기 장애 대비용 오프사이트 물리/Private 백업 권장)*
4. **트랙 분리:** 성격·툴체인이 다른 실습(예: 코드 탐색 vs 시뮬레이터/실험)은 스킬과 저장 디렉터리를 분리해 우선순위 혼선을 막는다.

---

## 폴더 구조

```text
.
├── GEMINI.md                    # 에이전트 전역 규칙 · 워크플로우 명세서 (핵심)
├── AGENTS.md                    # 벤더 중립 에이전트 진입점 (GEMINI.md 안내)
├── USER_MANUAL.md               # 초보자·연구자용 단계별 설치 및 일상 운영 매뉴얼
├── .gitignore                   # Obsidian 임시 파일 및 OS 캐시 제외
├── 00_Roadmap/
│   ├── Master_Roadmap_Template.md   # 목표 · 기간 · 트랙 마스터 로드맵
│   ├── Task_Dashboard.md            # Obsidian Tasks 자동 집계 대시보드
│   ├── Workflow_Diagram.md          # Mermaid · PNG 아키텍처 다이어그램
│   └── assets/                      # 공개용 아키텍처 PNG (한·영 2뷰 세트)
├── 01_Papers/
│   └── Paper_Reading_Queue.md       # 논문 대기열 (Backpressure 연동)
├── 02_Study_Notes/                  # 이론 / 코드 탐색 노트
├── 03_Lab_Experiments/              # 독립 실습 / 시뮬레이션 노트
├── 04_Writing_Drafts/               # 글쓰기 / 아웃풋 초안 (Work-to-Book)
├── 05_Language_Routine/             # 외국어 / 표현 루틴
├── 06_CS_DeepDive/                  # 심화 개념 아카이브 (참고 문헌 필수)
├── 07_My_Ideas/                     # 연구 / 프로젝트 아이디어 시드
├── 09_skills/
│   ├── skill -- daily-coach.md      # 일일 코치 메인 스킬
│   └── skill -- lab-track-template.md # 트랙별 독립 실습 스킬 템플릿
└── scripts/
    └── save-git-helper.ps1          # LATH 로컬 Git 세이브 포인트 도우미 (y/N 확인 게이트)
```

---

## 5분 시작 가이드 (Quickstart)

1. **저장소 복제 및 개인화:**
   ```bash
   git clone <this-repo-url> my-research-os
   cd my-research-os
   ```
   *(※ 개인 이력, 비공개 연구 아이디어, 가족/개인 메모를 넣을 경우 원격 저장소는 반드시 **Private**로 전환하세요.)*
2. **Obsidian 연결:**
   - Obsidian에서 `Open folder as vault`로 이 폴더를 엽니다.
   - 커뮤니티 플러그인 **`Tasks`**를 설치하면 `00_Roadmap/Task_Dashboard.md`가 자동 집계됩니다.
3. **기준선 입력 (`00_Roadmap/Master_Roadmap_Template.md`):**
   - 본인 이력서/포트폴리오 요약, 최종 도달 목표와 기한, 집중할 트랙(예: 논문, 코딩, 실험, 영어, 운동)을 채웁니다.
4. **에이전트 실행 (`Antigravity` / `Gemini CLI` 등):**
   - 아침: `"오늘 할 일 뭐지?"` → 당일 데일리 가이드 생성
   - 학습 중: `"한 번에 1문제씩 퀴즈 내줘"` / `"이 주장 팩트 체크해 줘"`
   - 마감: `"오늘 마무리 정리 해줘"` → 비계획 업적 승인 후 기록 & `Save Git Helper`(`./scripts/save-git-helper.ps1`) 또는 `"커밋해 줘"`로 `git commit` 후 대화창 졸업

---

## License

MIT License — 자유롭게 포크(Fork)하여 본인만의 `GEMINI.md`로 깎아 쓰시기 바랍니다.
