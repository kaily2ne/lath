> **Language:** English | [한국어](./README.md)

# Local-First `LATH` AI Research & Self-Management OS (`GEMINI.md` + `Obsidian` + `Git`)

> **Not a collection of one-off prompts — a local operating system for personal research and learning built on `Loop around the Human (LATH)`, `Backpressure`, and `Context Engineering`.**

This template repository is designed for solo researchers, engineers, and self-directed learners who want sustained output without burning out or letting AI think for them.
Unlike black-box `Vibe Coding` or passive `HITL` (where the human merely sits *inside* an AI pipeline), **`LATH` (`Loop around the Human`) puts the human at the center**—designing the rules, holding backpressure gates, and requiring understanding, approval, and commits before anything advances.

---

## Motivation: Why Build This?

When researching or studying alone for months, three practical bottlenecks consistently appear:
1. **No tangible deliverables:** Reading in your head leaves zero persistent artifacts → Every output is written to local `.md` files and tracked via `Git` commits.
2. **No accountability loop:** Without anyone to report to, consistency erodes → Daily checklists, a `21:00` wrap-up review, and weekly checks create structured feedback.
3. **Decision fatigue:** Deciding *"what should I work on today?"* every morning drains energy → A master roadmap plus yesterday's unfinished items automatically stage today's agenda.

---

## Core 4-Layer Architecture

![Local-First LATH Research OS — Conceptual & Control View](./00_Roadmap/assets/Public_Workflow_01_Conceptual_View_EN.png)

> **Architecture Diagrams (2-View Set):** [View 1: Conceptual & Control View](./00_Roadmap/assets/Public_Workflow_01_Conceptual_View_EN.png) | [View 2: Implementation & Vault View](./00_Roadmap/assets/Public_Workflow_02_Implementation_View_EN.png) | [More Diagrams](./00_Roadmap/Workflow_Diagram.md)

```mermaid
flowchart TB
  A["1. Baseline & Goals (00_Roadmap/)"] --> B["2. Daily Scheduling (GEMINI.md + 09_skills/)"]
  B --> C["3. Local Persistence (Obsidian .md + [[wikilinks]])"]
  C --> D["4. Control & Versioning (Backpressure · Quiz Audit · Git)"]
  D --> A
```

1. **Loop around the Human (`LATH`, Not `HITL`):** The workflow orbits around the human architect, not the other way around—separating what the human does from what the AI does, because *what doesn't enter your own head only creates the illusion of knowing.* Enforces `One Step at a Time` (one screen per turn) and quiz-based reverse verification.
2. **Input `Backpressure`:** If any existing paper or note still has `status: unread` or unchecked tasks (`[ ]`), the agent refuses to generate new summaries—preventing unread backlog guilt.
3. **Data Sovereignty (`Local-First`):** Pure local Markdown + local `Git` with zero third-party SaaS lock-in. *(Maintain an off-site physical backup or private remote repo to protect against single-device failure.)*
4. **Track Isolation:** Distinct activities with different toolchains (e.g., source-code exploration vs. simulator experiments) use separate skills and directories so priorities never collide.

---

## Repository Structure

```text
.
├── GEMINI.md                    # Core agent rules, backpressure gates & workflows
├── AGENTS.md                    # Vendor-neutral agent entry point (points to GEMINI.md)
├── README.md                    # Korean overview
├── README_EN.md                 # English overview (this file)
├── USER_MANUAL.md               # Step-by-step Korean manual
├── USER_MANUAL_EN.md            # Step-by-step English manual
├── .gitignore                   # Excludes Obsidian workspace state & OS artifacts
├── 00_Roadmap/
│   ├── Master_Roadmap_Template.md   # Goals, deadlines, baseline & tracks
│   ├── Task_Dashboard.md            # Obsidian Tasks auto-aggregation queries
│   ├── Workflow_Diagram.md          # Mermaid & PNG architecture diagrams
│   └── assets/                      # Public 2-view PNG diagrams (KR & EN)
├── 01_Papers/
│   └── Paper_Reading_Queue.md       # Prioritized reading queue (Backpressure gated)
├── 02_Study_Notes/                  # Track A: theory & codebase exploration notes
├── 03_Lab_Experiments/              # Track B: simulator & benchmark lab notes
├── 04_Writing_Drafts/               # Writing & publication drafts (Work-to-Book)
├── 05_Language_Routine/             # Daily language / expression drills
├── 06_CS_DeepDive/                  # Deep-dive concept notes (with verified references)
├── 07_My_Ideas/                     # Research & project idea seeds
├── 09_skills/
│   ├── skill -- daily-coach.md      # Main daily coaching & review skill
│   └── skill -- lab-track-template.md # Independent lab track template
└── scripts/
    └── save-git-helper.ps1          # LATH local Git checkpoint helper (with y/N gate)
```

---

## 5-Minute Quickstart

1. **Clone & Initialize:**
   ```bash
   git clone <this-repo-url> my-research-os
   cd my-research-os
   ```
   *(If you add personal resumes, unpublished ideas, or private notes, switch any remote repository to **Private** immediately.)*
2. **Open in Obsidian:**
   - Choose `Open folder as vault` and select `my-research-os`.
   - Install and enable the **`Tasks`** community plugin to activate `00_Roadmap/Task_Dashboard.md`.
3. **Set Your Baseline (`00_Roadmap/Master_Roadmap_Template.md`):**
   - Fill in your background/assets, target goal, deadline, and active tracks.
4. **Run with Your Coding/Research Agent (`Antigravity`, `Gemini CLI`, etc.):**
   - Morning: `"What should I work on today?"` → generates today's daily practice guide.
   - During study: `"Quiz me one question at a time"` / `"Fact-check this claim"`.
   - Evening: `"Wrap up today"` → logs approved wins, runs `Save Git Helper` (`./scripts/save-git-helper.ps1`) or `"Commit this for me"`, and closes out the session cleanly.

See [USER_MANUAL_EN.md](./USER_MANUAL_EN.md) for the complete step-by-step guide.

---

## License

MIT License — Fork freely and write your own `GEMINI.md`.
