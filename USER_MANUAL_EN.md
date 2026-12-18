---
title: "Local-First LATH Research OS User Manual (English)"
date: 2026-12-11
tags:
  - manual
  - guide
  - context-engineering
  - lath
status: active
---

> **Language:** English | [한국어](./USER_MANUAL.md)

# Local-First `LATH` Research OS User Manual

> Related: [[README_EN]] | [[GEMINI]] | [[AGENTS]] | [[00_Roadmap/Workflow_Diagram|Workflow Diagrams]]

This manual explains how a solo researcher, software engineer, or self-directed learner can install this template (`GEMINI.md` + `Obsidian` + `Git`) locally and operate a sustainable, artifact-producing daily loop with an AI coding/research agent.

---

## 0. Three Core Principles

1. **`LATH` (Loop around the Human):** Rather than passive `HITL` where the human sits inside an AI loop, the loop orbits around the human. The agent assists with retrieval, structuring, and drafting, while **rule design, understanding, judgment, approval, and commits stay strictly with the human.** Output is paced to `One Step at a Time` (one screen per turn).
2. **`Backpressure` (Preventing Input Overload):** New paper or reading summaries are blocked whenever any existing note remains `status: unread`. You cannot accumulate unread AI summaries out of habit.
3. **`Local-First` (Data Sovereignty):** Everything lives on your local disk as plain Markdown (`.md`) tracked by local `Git`—zero SaaS lock-in, full offline control, with explicit off-site backup discipline.

---

## 1. Initial Setup (One-Time, ~10 Minutes)

### 1-1. Clone the Template & Check Git
```powershell
git clone <this-repo-url> my-research-os
cd my-research-os
git status
```
*(Important: Once you add personal bios, unpublished research ideas, or private notes, keep any remote repository **Private** or run strictly local `Git`.)*

### 1-2. Connect Obsidian & Enable `Tasks`
1. Install [Obsidian](https://obsidian.md/) and select **`Open folder as vault`** → choose `my-research-os`.
2. Go to **Settings (⚙️)** → **Community plugins** → **Turn on community plugins**.
3. Search for **`Tasks`**, click **Install**, then **Enable**.
   - `00_Roadmap/Task_Dashboard.md` will automatically aggregate overdue, weekly, and completed tasks.

### 1-3. Open Workspace in Your Agent (`Antigravity` / `Gemini CLI` / `AGENTS.md`-compatible tools)
- Open `my-research-os` as the workspace root.
- The agent automatically loads **`GEMINI.md`** (and **`AGENTS.md`**) on startup, applying all workflows, templates, and pacing constraints without repeating long prompts.

### 1-4. `Save Git Helper` Shortcut & Global Command (Optional · Recommended)
Instead of typing `cd`, `git status`, `git add -A`, and `git commit` after every task, wire up the built-in checkpoint helper (`scripts/save-git-helper.ps1`):
- **Desktop Shortcut (Windows):** Right-click Desktop → `New` → `Shortcut` → paste the target below (name it `Save Git Helper`):
  ```text
  powershell.exe -NoExit -ExecutionPolicy Bypass -File "<vault-absolute-path>\scripts\save-git-helper.ps1"
  ```
- **Run `save-git-helper` from any folder (`$PROFILE`):**
  ```powershell
  if (-not (Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force | Out-Null }
  Add-Content -Path $PROFILE -Value "`nfunction save-git-helper { param([string]`$Message) & `"<vault-absolute-path>\scripts\save-git-helper.ps1`" `$Message }"
  . $PROFILE
  ```
  *(It shows changed files, warns on any deletions `D`, and commits only after explicit `y` confirmation.)*

---

## 2. Configure Your Baseline (Onboarding)

1. **Edit `00_Roadmap/Master_Roadmap_Template.md`:**
   - Fill in `target_goal`, `target_date`, and your current baseline (resume, past papers, blog posts, skill gaps).
   - Separate distinct tracks such as `Track A (Theory / Code Exploration)` and `Track B (Hands-On Lab / Simulator)`.
2. **Populate `01_Papers/Paper_Reading_Queue.md`:**
   - Add target papers or technical readings in priority order.

---

## 3. Daily Operating Loop (Prompt Cheat Sheet)

```text
  [Morning]  "오늘 할 일 뭐지?" / "What's on today's agenda?" ──▶ Generates daily guide & 1-unit knowledge
  [Daytime]  "논문 읽자" / "Let's read a paper"               ──▶ Creates 1 summary only if 0 unread remain
  [Study]    "Quiz me one question at a time"                  ──▶ Active recall + reverse fact-checking
  [Evening]  "오늘 마무리 정리 해줘" / "Wrap up today"         ──▶ Logs approved wins + local Git commit
```

### Step-by-Step Usage

#### ① Morning: Stage Today's Plan
- Prompt: `"What's on today's agenda?"` (or `"오늘 할 일 뭐지?"`).
- Generates `00_Roadmap/YYYY_MM_DD_daily_guide.md`.
- After digesting the daily knowledge unit, flip `knowledge_status: unread` → **`read`** in the file's YAML Properties so tomorrow advances to the next topic. *(If left `unread`, it carries over once; on the second carryover, it advances automatically to avoid stagnation.)*

#### ② Daytime: Reading (`Backpressure`) & Isolated Labs (`Track A/B`)
- **Papers:** Ask to summarize a paper (`01_Papers/`). Once you finish reading it, change `status: unread` → **`read`** to unlock the next summary.
- **Hands-On Tracks:** Keep `Track A (02_Study_Notes/)` and `Track B (03_Lab_Experiments/)` on separate checklist rows so codebase reading never crowds out simulator/benchmark execution.
- **Deep Dives:** Whenever an important concept comes up, ask the agent to archive it under `06_CS_DeepDive/` with verified references.

#### ③ Active Verification: Quizzes & Fact-Checking (`LATH`)
Do not consume AI output passively. Test both yourself and the agent:
- **Test yourself:** `"Quiz me one question at a time on this topic"`
- **Test the agent:** `"Fact-check whether prior work already solved this"` / `"Verify the exact terminology"`
- **Capture seeds:** `"Save this insight as a seed note in 07_My_Ideas/"`

#### ④ Evening (`~21:00`): Review & Local `Git` Commit
- Prompt: `"Wrap up today"` (or `"오늘 마무리 정리 해줘"`).
- The agent scans `git status` and new/modified files to propose **Unplanned Achievements**.
- Only **after your explicit confirmation**, it appends `- [x]` entries to today's guide and `00_Roadmap/Task_Dashboard.md`, then recommends a commit message so you can click **`Save Git Helper`** (or run `./scripts/save-git-helper.ps1`) and **graduate from that chat window**.
- **Optional chat shortcut (`"Commit this for me"`):** If you have already reviewed the changes together in chat, you can simply tell the agent **`"Commit this for me"`** (or **`"커밋해 줘"`**) to run the local `git add -A` and `git commit` directly. *(By `LATH` policy, the agent will never commit unprompted or run `git push` on its own.)*
  ```powershell
  .\scripts\save-git-helper.ps1 "daily: YYYY-MM-DD summary and progress"
  # Or manually:
  # git status; git add -A; git commit -m "daily: YYYY-MM-DD summary and progress"
  ```

---

## 4. Iterative Rule Tuning (`Refine as You Go`)

Treat `GEMINI.md` as living source code—refactor it whenever friction appears:

| Friction Observed | Rule Adjustment to Request |
|---|---|
| Agent dumps too much text at once | *"Enforce strict One Step at a Time—max one screen per turn in `GEMINI.md`."* |
| Two workflows compete or blur together | *"Split Track A and Track B into separate skills and folders."* |
| A track is too heavy for your current stage | *"Pause `[Track]` until `(Condition 1 AND Condition 2)` are met."* |
| Tone feels overly metaphorical or chatty | *"Remove metaphors and AI personification; keep responses factual and concise."* |

---

## 5. Backups, Sync Conflicts & Cost Control

1. **Single-Device Risk (Off-Site Backup Required):**
   - `Local-First` protects data sovereignty, but a dead SSD means data loss unless backed up. Periodically copy the vault to an **external drive** or push to a **Private Git remote**.
2. **Avoid Cloud-Drive Folder Sync Collisions:**
   - Placing an active Obsidian + Git vault inside OneDrive/Dropbox/Google Drive can create duplicate conflict files (e.g., `note 1.md`). Keep the working vault on a local non-synced folder and use **`Git`** for backup/sync.
3. **Tiered Model, Token Economy & Cross-Session Consistency:**
   - **1 Task = 1 Commit = Retire the Chat Window:** Long multi-topic chats resend the entire conversation history on every turn. Finishing a task, running `Save Git Helper` (`git commit`), and starting the next task in a fresh window eliminates redundant context scanning and cross-window state conflicts.
   - **Avoid Idle Scheduled Crons:** Disable recurring automations (e.g., daily paper crons) if they only wake up to hit a `status: unread` gate; trigger them manually when ready.
   - Use a fast/cost-efficient model for daily check-ins, drills, and routine note formatting; escalate to a stronger reasoning model only for strict fact-checking or complex code analysis.
   - Prefer plain text, `Mermaid`, and ASCII diagrams over frequent image generation to keep token usage low and `Git` diffs readable.
