#!/usr/bin/env python3
"""Python runner and input validator for pro-difficult-conversation-script."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "499",
  "slug": "pro-difficult-conversation-script",
  "title": "Preparing Calm, Constructive Scripts for Difficult Conversations",
  "description": "Equips users with structured preparation frameworks (SBI, NVC, and Crucial Conversations) and calm, non-defensive scripts for high-stakes workplace or personal conversations.",
  "category": "Career, Productivity & Creator",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Relationship & Context",
      "detail": "Who the conversation is with (manager, report, peer, client, partner) and power dynamic."
    },
    {
      "field": "Observable Facts",
      "detail": "2-3 specific recent examples (dates, actions, words) without emotional labels."
    },
    {
      "field": "Impact & Desired Outcome",
      "detail": "How the behavior affects the team/project/relationship and what concrete change is needed."
    },
    {
      "field": "Anticipated Reactions",
      "detail": "Likely defensive responses (denial, blame-shifting, silence, tears) to prepare for."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Strip Judgments into Observable Facts (SBI)",
      "actions": [
        "Separate raw Situation and Behavior (what a camera would record) from assumptions about intent.",
        "State the concrete Impact on work, trust, or outcomes clearly."
      ]
    },
    {
      "stepTitle": "Define Mutual Purpose & Conversation Goal",
      "actions": [
        "Clarify what you want for yourself, for the other person, and for the relationship.",
        "Check your own emotional state: wait until you can speak calmly without sarcasm or urgency."
      ]
    },
    {
      "stepTitle": "Draft the Opening 30-Second Script",
      "actions": [
        "Write a respectful opening: Mutual Intent + Specific Observation + Impact + Open Question inviting their view.",
        "Ensure the setting is private, scheduled in advance (no ambush), and free of distractions."
      ]
    },
    {
      "stepTitle": "Prepare De-Escalation & Pivot Responses",
      "actions": [
        "Script calm replies for defensiveness ('I'm not attacking your commitment; I want us to solve X together') and silence.",
        "Keep a pause phrase ready if emotions spike ('Let's take 10 minutes / revisit tomorrow so we handle this well')."
      ]
    },
    {
      "stepTitle": "Lock Agreements & Written Recap",
      "actions": [
        "Summarize the agreed behavioral change and check-in date verbally, followed by a brief, neutral written recap if workplace-related.",
        "Follow through on any commitments you made during the talk to reinforce mutual trust."
      ]
    }
  ],
  "rules": [
    "SBI+Q Formula: Situation (When/Where) + Behavior (Observable Action) + Impact (Result) + Question ('How do you see it?').",
    "Contrast Statement ('I don't mean X; I do mean Y'): Use immediately if the other person looks defensive or misunderstood.",
    "No-Sandwich Rule: Never bury critical feedback between fake compliments; be kind, direct, and clear."
  ],
  "pitfalls": [
    "Using absolute labels ('You always', 'You never', 'You're careless') that trigger instant defensiveness.",
    "Having high-stakes conversations over Slack/text instead of voice or video/in-person.",
    "Hinting indirectly for months out of politeness until resentment explodes.",
    "Dominating the conversation instead of pausing after the opening to let the other person respond."
  ],
  "checklist": [
    "SBI Fact-vs-Story preparation worksheet.",
    "Word-for-word 30-second opening script and setting checklist.",
    "Defensive-reaction de-escalation cheat sheet.",
    "Post-conversation agreement recap template."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
