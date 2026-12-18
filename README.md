# Preparing Calm, Constructive Scripts for Difficult Conversations (Chuẩn bị kịch bản điềm tĩnh, mang tính xây dựng cho cuộc trò chuyện khó)

> **Category / Danh mục:** Career, Productivity & Creator | **Repository:** `vbc-official/pro-difficult-conversation-script` | **License:** MIT

- **EN:** Equips users with structured preparation frameworks (SBI, NVC, and Crucial Conversations) and calm, non-defensive scripts for high-stakes workplace or personal conversations.
- **VI:** **Chuẩn bị kịch bản điềm tĩnh, mang tính xây dựng cho cuộc trò chuyện khó** - Trang bị khung chuẩn bị có cấu trúc (SBI, NVC và Crucial Conversations) cùng lời thoại bình tĩnh, không phòng thủ cho các cuộc trao đổi nhạy cảm nơi công sở hoặc đời sống.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Preparing Calm, Constructive Scripts for Difficult Conversations** (**Chuẩn bị kịch bản điềm tĩnh, mang tính xây dựng cho cuộc trò chuyện khó**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Delivering critical performance feedback to a direct report, peer, or manager.
- Addressing recurring boundary violations, missed commitments, or interpersonal friction.
- Resigning gracefully, pushing back on unrealistic deadlines, or discussing equity/role concerns.
- De-escalating tension before a conversation turns into an argument or avoidance.

**Sample Prompts (EN / VI):**
- *"Use `pro-difficult-conversation-script` to execute Preparing Calm, Constructive Scripts for Difficult Conversations for my current project."*
- *"Áp dụng skill `pro-difficult-conversation-script` (Chuẩn bị kịch bản điềm tĩnh, mang tính xây dựng cho cuộc trò chuyện khó) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Preparing Calm, Constructive Scripts for Difficult Conversations."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Separate Facts From Stories: Lead with observable behaviors and specific impacts, never mind-reading or character attacks.
- Mutual Purpose First: Signal care for the relationship and shared goals before raising the hard issue.
- Curiosity Over Prosecution: Ask open questions ('Help me understand your perspective') to invite dialogue rather than defensiveness.
- Clear Next Step: End every hard conversation with an explicit, mutually agreed action and follow-up date.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Relationship & Context** | Who the conversation is with (manager, report, peer, client, partner) and power dynamic. |
| **Observable Facts** | 2-3 specific recent examples (dates, actions, words) without emotional labels. |
| **Impact & Desired Outcome** | How the behavior affects the team/project/relationship and what concrete change is needed. |
| **Anticipated Reactions** | Likely defensive responses (denial, blame-shifting, silence, tears) to prepare for. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Relationship & Context": "<Who the conversation is with (manager, report, p>",
  "Observable Facts": "<2-3 specific recent examples (dates, actions, wo>",
  "Impact & Desired Outcome": "<How the behavior affects the team/project/relati>",
  "Anticipated Reactions": "<Likely defensive responses (denial, blame-shifti>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Strip Judgments into Observable Facts (SBI)
  - Separate raw Situation and Behavior (what a camera would record) from assumptions about intent.
  - State the concrete Impact on work, trust, or outcomes clearly.

### Step 2: Define Mutual Purpose & Conversation Goal
  - Clarify what you want for yourself, for the other person, and for the relationship.
  - Check your own emotional state: wait until you can speak calmly without sarcasm or urgency.

### Step 3: Draft the Opening 30-Second Script
  - Write a respectful opening: Mutual Intent + Specific Observation + Impact + Open Question inviting their view.
  - Ensure the setting is private, scheduled in advance (no ambush), and free of distractions.

### Step 4: Prepare De-Escalation & Pivot Responses
  - Script calm replies for defensiveness ('I'm not attacking your commitment; I want us to solve X together') and silence.
  - Keep a pause phrase ready if emotions spike ('Let's take 10 minutes / revisit tomorrow so we handle this well').

### Step 5: Lock Agreements & Written Recap
  - Summarize the agreed behavioral change and check-in date verbally, followed by a brief, neutral written recap if workplace-related.
  - Follow through on any commitments you made during the talk to reinforce mutual trust.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- SBI+Q Formula: Situation (When/Where) + Behavior (Observable Action) + Impact (Result) + Question ('How do you see it?').
- Contrast Statement ('I don't mean X; I do mean Y'): Use immediately if the other person looks defensive or misunderstood.
- No-Sandwich Rule: Never bury critical feedback between fake compliments; be kind, direct, and clear.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Using absolute labels ('You always', 'You never', 'You're careless') that trigger instant defensiveness.
- [!] Having high-stakes conversations over Slack/text instead of voice or video/in-person.
- [!] Hinting indirectly for months out of politeness until resentment explodes.
- [!] Dominating the conversation instead of pausing after the opening to let the other person respond.

### Verification Checklist
- [ ] SBI Fact-vs-Story preparation worksheet.
- [ ] Word-for-word 30-second opening script and setting checklist.
- [ ] Defensive-reaction de-escalation cheat sheet.
- [ ] Post-conversation agreement recap template.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/pro-difficult-conversation-script.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\pro-difficult-conversation-script` (Windows) or `~/.gemini/config/plugins/pro-difficult-conversation-script` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/pro-difficult-conversation-script/` into `.agents/skills/pro-difficult-conversation-script` or `.claude/skills/pro-difficult-conversation-script`.

### Repository Layout / Cấu trúc tệp
```text
pro-difficult-conversation-script/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/pro-difficult-conversation-script/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
