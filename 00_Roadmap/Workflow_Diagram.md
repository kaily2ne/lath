---
title: "Local-First LATH Research OS Architecture Diagrams"
date: 2026-12-11
tags:
  - roadmap
  - workflow
  - diagram
  - lath
  - backpressure
status: "active"
---

# Local-First `LATH` Research OS 아키텍처 다이어그램

> 관련 문서: [[README]] | [[GEMINI]] | [[Master_Roadmap_Template]] | [[Task_Dashboard]]

GitHub README 및 Obsidian 본문 가독성에 맞춰 **가로 최대 3열, 세로 흐름 중심**으로 정리한 공개 템플릿용 아키텍처 다이어그램입니다. 아래 **고해상도 PNG 2뷰 세트(개념·제어 뷰 / 구현·Vault 뷰, 한·영 총 4종)**와 `Mermaid` 텍스트 다이어그램을 함께 제공합니다.

### 고해상도 아키텍처 PNG (한·영 4종)

- **한국어 (Korean):**
  - **View 1 — 개념 · 제어 아키텍처:** [Public_Workflow_01_Conceptual_View.png](./assets/Public_Workflow_01_Conceptual_View.png)
  - **View 2 — 구현 · 툴체인 · Vault 아키텍처:** [Public_Workflow_02_Implementation_View.png](./assets/Public_Workflow_02_Implementation_View.png)
- **English:**
  - **View 1 — Conceptual & Control View:** [Public_Workflow_01_Conceptual_View_EN.png](./assets/Public_Workflow_01_Conceptual_View_EN.png)
  - **View 2 — Implementation & Vault View:** [Public_Workflow_02_Implementation_View_EN.png](./assets/Public_Workflow_02_Implementation_View_EN.png)

![Local-First LATH Research OS — 개념 · 제어 뷰](./assets/Public_Workflow_01_Conceptual_View.png)
![Local-First LATH Research OS — 구현 · 툴체인 · Vault 뷰](./assets/Public_Workflow_02_Implementation_View.png)

---

## 1. 전체 워크플로우 및 `Backpressure` 게이트

```mermaid
flowchart TD
    U["사용자 세션 시작 (Loop around the Human)"] --> G1("트랙 선택")

    G1 -->|"데일리 루틴"| D1["데일리 가이드 생성"]
    G1 -->|"논문 · 읽기"| B1("미독 상태 점검")
    G1 -->|"이론/코드 · 실험 · 글쓰기"| W1["독립 트랙 실습 및 아웃풋"]

    D1 --> D2["오늘 할 일 · 운동 · 1일 1지식"]
    B1 -->|"unread 없음"| B2["신규 1일 1건 생성"]
    B1 -->|"unread 있음"| B3["생성 차단 · 기존 미독 안내"]

    D2 --> Q["퀴즈 역검증 및 1단계 승인 (LATH)"]
    B2 --> Q
    W1 --> Q

    Q --> Hub["Obsidian .md 저장 · Task_Dashboard 집계"]
    Hub --> End["21:00 비계획 업적 승인 · Save Git Helper 커밋 · 대화창 졸업"]
```

---

## 2. `1일 1지식` 평일 2일 블록 순환 및 1회 이월 규칙

```mermaid
flowchart TD
    S["데일리 가이드 생성 시점"] --> C1("요일 확인")
    C1 -->|"토 · 일"| W["순환 제외 · 주간 회고 / 차주 계획"]
    C1 -->|"월 ~ 금"| P("전날 read 여부 확인")

    P -->|"read 완료"| N1["다음 슬롯 신규 생성"]
    P -->|"미독 · 0회 이월"| K1["1차 이월 후 재노출"]
    P -->|"미독 · 1회 이월"| N2["2회차 정체 방지 · 다음 슬롯 강제 전환"]

    N1 --> T1["1~2일차: 트랙 A (이론·코드 1/2 → 2/2)"]
    N2 --> T1
    T1 --> T2["3~4일차: 트랙 B (실험·시뮬레이터 1/2 → 2/2)"]
    T2 --> T3["5~6일차: 트랙 C (언어·글쓰기 1/2 → 2/2)"]
    T3 -->|"1턴 완료 후 반복"| T1
```

---

## 3. 도구 계층 및 데이터 주권 (`Local-First` 파이프라인)

```mermaid
flowchart LR
    M["GEMINI.md · AGENTS.md (규칙 명세)"] --> A["코딩/리서치 에이전트 (Antigravity 등)"]
    A -->|"Human 승인 후 기록"| O["Obsidian Vault (로컬 Markdown DB)"]
    O -->|"작업 끝 = save-git-helper 커밋 · 창 졸업"| G["로컬 Git (객관적 산출물 로그)"]
    G -.->|"권장 오프사이트 백업"| B["외장 드라이브 / Private 원격 저장소"]
```

---

## 4. `Skills` · 워크플로우 & 폴더 분리 매핑

```mermaid
flowchart TD
    S1["일일 코칭 · 마감: daily-coach · Workflow 4 · Workflow 5"] --> F1["00_Roadmap/ · 09_skills/"]
    S2["독립 실습 트랙: Track A (이론·코드) / Track B (실험·툴)"] --> F2["02_Study_Notes/ · 03_Lab_Experiments/"]
    S3["읽기 · 아웃풋 · 심화: Paper Summary · Language · CS DeepDive"] --> F3["01_Papers/ · 04_Writing_Drafts/ · 05_Language_Routine/ · 06_CS_DeepDive/ · 07_My_Ideas/"]
```
