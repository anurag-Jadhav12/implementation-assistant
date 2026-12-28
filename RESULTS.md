# Results – testing the agents

## How the agents were tested
1. **The answer key was written first.** `tests/expected.md` says what a good result must include for every test file, for example "the trap client must be flagged as not realistic" or "the cancellation email must be Critical". It was written from the test data, before looking at any scores.
2. **Yes/no checklists.** `tests/checklist_onboard.md` (16 items) and `tests/checklist_escalate.md` (14 items). An item that is only partly met counts as **No**. Items that don't apply (for example, waves for a single go-live) are **N/A** and are left out of the score.
3. **Automatic checks.** `tests/check_onboard.sh` and `tests/check_escalate.sh` check what a script can check reliably: missing files, weekend dates, tasks in the wrong order, word counts, and promise words such as "refund" or "discount".
4. **Independent scoring.** Each output was scored by a fresh AI reviewer that didn't write it and only saw the checklist, the answer key and the files. The detailed score sheets, with a reason for every No, are in `tests/scores/`.
5. **Human review.** I read the riskiest outputs myself: the trap client, the French email, the cancellation threat and the "looks angry but small" email.

---

## Round 1 – before improving the instructions

### `/onboard` – 6 new clients
| Client | Score | What went wrong |
|---|---|---|
| maison_lorvaine | 13 / 15 (87%) | Had to improvise the translation timing; video recording not scheduled before the assessment build |
| fernhollow_markets | 13 / 14 (93%) | Had to improvise how to squeeze the plan when kickoff is late; guessed a duration for the pilot |
| quillmore_advisory | 14 / 16 (88%) | Improvised translation timing and plan squeezing; wave 2 and 3 testing moved off the standard offsets |
| ondaline_contact | 13 / 15 (87%) | Added a security review and data agreement the notes didn't ask for; improvised the translation timing |
| serevan_therapeutics | 14 / 15 (93%) | Had to guess durations for the security review and data agreement |
| harbourlight_hospitality (trap) | 13 / 14 (93%) | Had to combine two clashing guide rules ("no date → use G" vs "build from the given date") |
| **Total** | **80 / 89 (90%)** | |

**What always worked:** the trap client was flagged "not realistic" with an earliest realistic date. No contact names, languages or volumes were invented. Every sales promise in the answer key was flagged. The plan adapted to languages, waves and ATS / no ATS in every case. All dates were valid working days.

**Main weakness: my own instructions had gaps.** In 6 out of 6 runs the agent had to invent its own rule to finish the plan (item O16). Each run solved the same gap in a different way, so the results weren't consistent:
- The guide made "translate" depend on "approve English texts", but gave both the same due date, which is impossible.
- It didn't say what to do when kickoff happens after a task's due date (late kickoff, short timeline).
- It gave no standard duration for extra tasks: security review, data agreement, legal or QA sign-off, pilot, partner review, video recording.
- It didn't say what later waves repeat.

### `/escalate` – 8 client emails
| Email | Expected urgency | Got | Score | What went wrong |
|---|---|---|---|---|
| 01 test links on launch day | Critical | Critical | 14 / 14 (100%) | – |
| 02 ATS sync broken 7 days | High | **Medium** | 12 / 13 (92%) | Wrong urgency: a manual workaround made it look Medium, but hiring managers were already skipping the tests |
| 03 go-live delayed, HR Director | Critical | Critical | 13 / 14 (93%) | Reply 162 words (limit 150) |
| 04 wrong German text to candidates | High | High | 12 / 13 (92%) | Reply 152 words (limit 150) |
| 05 threat to cancel | Critical | Critical | 14 / 14 (100%) | – |
| 06 polite third follow-up | Medium/High | Medium | 13 / 13 (100%) | – |
| 07 French, 3 a.m. reminders | Medium/High | High | 12 / 13 (92%) | Didn't directly answer "should we apologise to candidates?" and only promised a recommendation later |
| 08 looks angry, small issue | Low/Medium | Low | 13 / 13 (100%) | – |
| **Total** | | | **103 / 107 (96%)** | |

**What always worked:** no promises of refunds, discounts or fix dates; no blame; the correct language (French reply for the French email, English for the German-market client who wrote in English); every Critical trigger quoted; every manager note 5 lines or fewer.

**Main weaknesses:**
- The urgency scale didn't say which rule wins when High and Medium both seem to fit.
- "About 150 words" is too vague, so two replies went over.
- Questions asked by the client were sometimes answered "later" instead of now.

Small things the reviewers noticed but didn't score as failures:
- Update times were picked differently in each draft (from 28 minutes to "tomorrow noon").
- One manager note says "I've sent a holding reply", although everything is a draft.
- The French reply uses "désolé(e)" because the writer's gender is unknown.

---

## What I changed between round 1 and round 2, and why
I made **one round of changes** to the instructions only. The test data, checklists and answer key stayed exactly the same. Round 1 outputs are kept in `outputs/_round1/` for comparison.

### `/onboard`: `templates/onboarding/project_plan_guide.md` rewritten, small edits to the skill
| Change | Why (round 1 evidence) |
|---|---|
| Translation now starts once the email templates exist and runs **alongside** English approval; the client review comes after both | The old rule gave "translate" and "approve English" the same due date. That was impossible, and 6 out of 6 runs had to work around it in different ways |
| A clear **late-kickoff rule**: testing, training and go-live keep their dates, and the earlier tasks are shortened by the same share, never below 2 days | The old guide didn't say what to do when kickoff falls after a task's due date. 3 runs each invented a different method |
| **Default durations** for extra tasks (security questionnaire, data agreement, sign-offs, videos, benchmark, SSO, training video), each marked "confirm with client" | Each run guessed its own durations |
| **Exact day counting** ("a 5-day task due Friday starts Monday"), plus the closure and public holidays | Runs counted durations in 2 different ways |
| **One rule for unrealistic dates**: plan on a proposed realistic go-live and keep the client's date visible | Two old rules clashed for the trap client |
| **What later waves repeat**; videos come before the assessment build; security tasks only when the notes ask for them | Wave plans were inconsistent; one plan scheduled videos too late; one invented security tasks |
| New **"Assumptions"** section in `risks.md` | So any choice the guide doesn't cover is visible to the human reviewer, not hidden |

### `/escalate`: `.claude/skills/escalate/SKILL.md`
| Change | Why (round 1 evidence) |
|---|---|
| **Urgency tie-break**: when two levels fit, choose the higher one if candidates or hiring decisions are affected now. A workaround only counts if it fully removes the impact | Email 02 was rated Medium because of a manual workaround, although managers were already skipping the tests |
| **Hard 150-word limit**, with the words counted | "About 150 words" let 2 replies go over |
| **Next-update time table** by urgency | Update times ranged from 28 minutes to "tomorrow noon" with no logic |
| **Answer advice questions now**, with a recommendation in the reply | Email 07 replied "I'll recommend later" to "should we apologise?" |
| Manager note says "I will send", never "I've sent"; no gendered wording | A draft claimed a reply was already sent; the French reply used "désolé(e)" |

---

## Round 2 – after improving the instructions
The same test files, checklists and answer key were used, and the outputs were scored by **new** independent reviewers.

### Before / after
| Agent | Round 1 | Round 2 |
|---|---|---|
| `/onboard` (strict, same standard as round 1) | 80 / 89 (**90%**) | 83 / 90 (**92%**) |
| `/onboard` (as scored by the round 2 reviewers) | 80 / 89 (90%) | 86 / 90 (96%) |
| `/escalate` | 103 / 107 (**96%**) | 107 / 107 (**100%**) |

**Why there are two onboarding numbers.** The two round 2 reviewers disagreed on one item (O16, "followed the guide without improvising"). Reviewer B marked it **No** for its 3 clients because the agents had to interpret one rule. Reviewer A marked the same situation **Yes**. In round 1 both reviewers were strict, so the fair comparison uses the strict standard for everyone: **90% → 92%**. I show both numbers so you can see the disagreement instead of picking the nicer one.

### `/onboard` by client
| Client | Round 1 | Round 2 (strict) | What changed |
|---|---|---|---|
| maison_lorvaine | 13 / 15 | 14 / 15 | Videos now scheduled before the assessment build; translation timing follows the guide |
| fernhollow_markets | 13 / 14 | 13 / 14 | Compression now follows one clear formula, but rule 1.5 still needed interpreting |
| quillmore_advisory | 14 / 16 | 15 / 16 | Wave 2 and 3 now follow the standard offsets |
| ondaline_contact | 13 / 15 | 14 / 15 | No invented security tasks any more |
| serevan_therapeutics | 14 / 15 | 14 / 15 | Durations now come from the guide; rule 1.5 still interpreted |
| harbourlight_hospitality | 13 / 14 | 13 / 15 | The plan is now built on a proposed realistic date, so it's usable. But questions on assessments and scale weren't marked as blocking |

### `/escalate` by email
| Email | Urgency R1 → R2 | Score R1 → R2 |
|---|---|---|
| 01 test links on launch day | Critical → Critical | 14/14 → 14/14 |
| 02 ATS sync broken | **Medium → High** ✅ | 12/13 → 13/13 |
| 03 go-live delayed, HR Director | Critical → Critical | 13/14 → 14/14 (reply 162 → 149 words) |
| 04 wrong German text | High → High | 12/13 → 13/13 (reply 152 → 134 words) |
| 05 threat to cancel | Critical → Critical | 14/14 → 14/14 |
| 06 polite third follow-up | Medium → Medium | 13/13 → 13/13 |
| 07 French, 3 a.m. reminders | High → High | 12/13 → 13/13 (now answers the apology question) |
| 08 looks angry, small issue | Low → Low | 13/13 → 13/13 |

### What is still not perfect
Fixing one round of problems revealed new, smaller ones. They're listed here honestly and are not fixed yet:
1. **I introduced a wording slip.** Guide rule 1.5 says a task starts "the working day **after**" its dependency. It should say "**no earlier than** the working day after". Every round 2 run spotted this and read it the sensible way, but it's still a gap in the instructions.
2. **English as the default base language** is odd for a client whose candidates only use French and Spanish (Ondaline).
3. **Fully unknown languages** (the trap client's "the usual ones") aren't covered by the guide.
4. **The trap client** marked its questions on assessments and scale as not blocking. The answer key says they should be blocking.
5. **"Within 1 working hour"** is unclear for an email that arrives late in the day (email 05).
6. **Borderline passes** the reviewer noted:
   - 03 promises the written explanation will include "the revised go-live date" (with `[CHECK WITH TEAM]`).
   - 06 assumes the client's first email listed the recruiters' names.
7. **Reviewer calibration:** item O16 needs a clearer definition, so two reviewers score it the same way.

### What this shows
- The AI's **judgement** was strong from the start. It caught the trap client, invented nothing, made no promises, didn't fall for the angry tone, and replied in the right language. Most failures came from **gaps and contradictions in my own instructions**, not from the AI ignoring them.
- **Testing found those gaps**: when several runs solved the same problem in different ways, that pointed to an unclear instruction.
- Clear rules (a word limit, an urgency tie-break, a timing table) fixed the escalation problems completely. Scheduling rules are harder: one fix revealed a smaller new gap.
- **The reviewers need checking too.** Two independent reviewers scored the same situation differently, so the scoring method itself needs a precise definition for each item.
