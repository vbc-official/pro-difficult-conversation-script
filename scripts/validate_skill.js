#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
