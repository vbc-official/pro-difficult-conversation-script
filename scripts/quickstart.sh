#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="499"
SKILL_SLUG="pro-difficult-conversation-script"
REPO_URL="https://github.com/vbc-official/pro-difficult-conversation-script.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Relationship & Context" "Who the conversation is with (manager, report, peer, client, partner) and power dynamic."
  printf '  - %s: %s\n' "Observable Facts" "2-3 specific recent examples (dates, actions, words) without emotional labels."
  printf '  - %s: %s\n' "Impact & Desired Outcome" "How the behavior affects the team/project/relationship and what concrete change is needed."
  printf '  - %s: %s\n' "Anticipated Reactions" "Likely defensive responses (denial, blame-shifting, silence, tears) to prepare for."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] SBI Fact-vs-Story preparation worksheet."
  printf '%s\n' "2. [ ] Word-for-word 30-second opening script and setting checklist."
  printf '%s\n' "3. [ ] Defensive-reaction de-escalation cheat sheet."
  printf '%s\n' "4. [ ] Post-conversation agreement recap template."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Strip Judgments into Observable Facts (SBI)"
  printf '   - %s\n' "Separate raw Situation and Behavior (what a camera would record) from assumptions about intent."
  printf '   - %s\n' "State the concrete Impact on work, trust, or outcomes clearly."
  printf '%s\n' "2. Define Mutual Purpose & Conversation Goal"
  printf '   - %s\n' "Clarify what you want for yourself, for the other person, and for the relationship."
  printf '   - %s\n' "Check your own emotional state: wait until you can speak calmly without sarcasm or urgency."
  printf '%s\n' "3. Draft the Opening 30-Second Script"
  printf '   - %s\n' "Write a respectful opening: Mutual Intent + Specific Observation + Impact + Open Question inviting their view."
  printf '   - %s\n' "Ensure the setting is private, scheduled in advance (no ambush), and free of distractions."
  printf '%s\n' "4. Prepare De-Escalation & Pivot Responses"
  printf '   - %s\n' "Script calm replies for defensiveness ('I'm not attacking your commitment; I want us to solve X together') and silence."
  printf '   - %s\n' "Keep a pause phrase ready if emotions spike ('Let's take 10 minutes / revisit tomorrow so we handle this well')."
  printf '%s\n' "5. Lock Agreements & Written Recap"
  printf '   - %s\n' "Summarize the agreed behavioral change and check-in date verbally, followed by a brief, neutral written recap if workplace-related."
  printf '   - %s\n' "Follow through on any commitments you made during the talk to reinforce mutual trust."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "SBI+Q Formula: Situation (When/Where) + Behavior (Observable Action) + Impact (Result) + Question ('How do you see it?')."
  printf '  * %s\n' "Contrast Statement ('I don't mean X; I do mean Y'): Use immediately if the other person looks defensive or misunderstood."
  printf '  * %s\n' "No-Sandwich Rule: Never bury critical feedback between fake compliments; be kind, direct, and clear."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
