# Project plan guide – how to build `project_plan.csv`

This guide tells the `/onboard` agent how to turn a go-live date into a full task list.
The idea: **start from go-live (called G) and work backwards.**
Follow it exactly. If you still meet a case it doesn't cover, make the smallest sensible choice and write it under "Assumptions" in `risks.md`.

## 1. Counting dates
1. **Format:** `YYYY-MM-DD`.
2. **Working days:** Monday–Friday. TalentBridge is **closed 24 December – 1 January**, so these are not working days either.
3. **Offsets:** "G-6w" means the same weekday as G, 6 weeks earlier. If that lands on a non-working day, use the previous working day.
4. **Durations include both ends:** a 5-day task due on a Friday starts on the Monday of that week. A 1-day task starts and ends on the same day. `start_date` = due date minus (duration − 1) working days.
5. **Order:** every task starts **the working day after** its last dependency is due. The only exception is T02, which happens on the same day as T01 (kickoff).
6. **Public holidays** in the client's countries: don't move dates for them. If one falls in the last 2 weeks before go-live, list it as a Low risk.

## 2. Key dates
- **Kickoff date:** the first working day that is at least 5 working days after today (not counting the closure). T01 and T02 use this date.
- **Which go-live date to plan for:**

| Situation | Plan for… |
|---|---|
| Notes give a go-live date, and it is 6+ weeks after today | That date. |
| Notes give a go-live date, but it is **under 6 weeks** after today | The **earliest realistic go-live**: kickoff + 9 weeks (+2 weeks if there is a security questionnaire or data agreement), on the same weekday as kickoff. In row T17's notes write `PROPOSED go-live – client asked for <date>`. |
| Notes give **no** go-live date | `G` as a placeholder. Write dates as `G-6w` and put "Go-live date to confirm" in the notes of T01. Don't calculate real dates. |
| Rollout in waves with a wave date missing | Same as "no date", with `G2`, `G3`… for that wave only. |

## 3. Standard task library (one-wave project)

| ID | Phase | Task | Owner | Due | Duration (working days) | Depends on |
|---|---|---|---|---|---|---|
| T01 | Kickoff | Kickoff meeting | Both | Kickoff date | 1 | – |
| T02 | Kickoff | Send client checklist and plan | TalentBridge | Kickoff date | 1 | T01 |
| T03 | Kickoff | Send branding assets | Client | G-8w | 5 | T02 |
| T04 | Kickoff | Send recruiter list and user roles | Client | G-7w | 5 | T02 |
| T05 | Configuration | Configure branding and candidate pages | TalentBridge | G-7w | 5 | T03 |
| T06 | Configuration | Agree assessment content and scoring | Both | G-7w | 10 | T01 |
| T07 | Configuration | Build assessments | TalentBridge | G-6w | 5 | T06 |
| T08 | Configuration | Configure candidate email templates | TalentBridge | G-6w | 3 | T05 |
| T09 | Configuration | Approve email texts (base language) | Client | G-5w | 5 | T08 |
| T10 | Integration | Provide ATS sandbox access and technical contact | Client | G-7w | 5 | T01 |
| T11 | Integration | Configure ATS integration | TalentBridge | G-5w | 10 | T10 |
| T12 | Integration | End-to-end integration test | Both | G-4w | 5 | T11 |
| T13 | Testing | User acceptance testing (client tests everything) | Client | G-3w | 5 | T07;T09;T12 + every review, check and "add" task |
| T14 | Testing | Fix testing feedback | TalentBridge | G-2w | 5 | T13 |
| T15 | Testing | Final sign-off and go / no-go | Both | G-1w | 1 | T14 + every sign-off task |
| T16 | Training | Recruiter training | TalentBridge | G-1w | 3 | T04;T07 |
| T17 | Go-live | Go-live | Both | G | 1 | T15;T16 |
| T18 | Hypercare | Daily check-ins in the first week | TalentBridge | G+1w | 5 | T17 |
| T19 | Handover | Handover meeting to Customer Success Manager | Both | G+2w | 1 | T18 |

New tasks get IDs from T20 upwards. Removed tasks keep their IDs out of the plan (gaps are fine).

## 4. How to adapt the plan to the client
Apply **every** row that matches the notes. Durations marked "default" should say `default duration – confirm with client` in the notes column.

| If the notes say… | Then add or change… |
|---|---|
| **More than one language** | The **base language** is the one the notes name for content. If they don't name one, use English as the working base and add a **blocking** question. For **each other language**, add "Translate candidate texts – {lang}" (TalentBridge, due G-5w, 5 days, depends on **T08**; it runs alongside T09, and the note says "late changes to base text must be re-translated") and "Review translation – {lang}" (Client, due G-4w, 5 days, depends on the translate task **and** T09). |
| A language that is only possible ("maybe") | Add its tasks with `CONDITIONAL` in the notes, plus a question. |
| **Right-to-left language** (Arabic, Hebrew…) | "Check right-to-left display" (TalentBridge, due G-4w, 2 days, depends on that language's translate task). |
| **Waves** | Wave 1 uses the full library. **Each later wave repeats**, with its own G: T06+T07 (only if new content), T08+T09 (only if new languages or emails), translate/review per new language, video tasks if any, T13, T14, T15, T16, T17, T18. **Not repeated:** T01–T05, T10–T12 (integration is built once), T19 (once, after wave 1). Put `W1`, `W2`… in the `wave` column and prefix IDs, e.g. `W2-T13`. |
| **No ATS** | Remove T10–T12 and drop T12 from T13's dependencies. Note "No ATS – TalentBridge is the main tool" on T05. |
| **ATS not named / integration unclear** | Keep T10–T12 and add "Confirm which ATS and integration needs" (Client, due G-8w, 5 days, depends on T01). T10 depends on it. |
| The notes **explicitly** ask for a **security questionnaire, data processing agreement (DPA) or DPO review** | "Complete security questionnaire" (Both, due G-8w, 15 days default, depends on T01) and "Sign data processing agreement" (Client, due G-8w, 15 days default or the notes' upper estimate, depends on T01). T05, T07 and T11 also depend on both. A simple question about where data is stored is **only a question**, not these tasks. |
| **Client records its own videos** (assessment questions or welcome videos) | "Record videos" (Client, due G-5w, 10 days default, depends on T06) and "Add videos to assessments / candidate pages" (TalentBridge, due G-4w, 3 days, depends on the recording task and T07). T13 depends on the "add" task. One pair per wave if each wave has its own videos. |
| **Sign-off by another team**: legal, QA or compliance, partners, brand team | "{Team} sign-off – {what}" (Client, due G-2w, duration from the notes or 10 days default, depends on what they review: T07, T09 and/or the translation reviews). T15 depends on it. If the notes give a duration that doesn't fit, keep the due date and say so in risks. |
| **Brand-critical** client (strict brand book, "won't launch if…") | "Brand approval of candidate pages" (Client, due G-6w, 5 days, depends on T05). T13 depends on it. |
| **SSO** requested | "Set up SSO" (Both, due G-4w, 5 days, depends on T04). T13 depends on it. |
| **100+ recruiters or managers** to train | Replace T16 with "Train-the-trainer session" (TalentBridge, due G-1w, 2 days, depends on T04;T07), and add the internal task "Record training video" (TalentBridge, due G-2w, 5 days, depends on T07). Don't offer the video to the client unless the notes say it was agreed. |
| **Benchmark** group (e.g. current employees take the tests) | "Run benchmark group" (Client, due G-2w, 10 days default, depends on T07). T15 depends on it. |
| **Pilot** that is confirmed | Treat the pilot as wave 1 and the full rollout as wave 2. If the pilot is unclear, plan a single go-live and ask a **blocking** question. |

## 5. Late kickoff: compressing the plan
After building the plan, check whether any task would **start before the working day after kickoff** (other than T01/T02). If none does, the plan is not compressed. Otherwise:

1. **Keep fixed:** T13 and every task due on or after G-3w. They keep their guide dates.
2. **Compress the rest:** every task due before G-3w, in the order of the standard plan.
   - **A** = working days from the day after kickoff up to the day before T13 starts.
   - **S** = working days from the earliest start date in the uncompressed plan up to the day before T13 starts.
   - New duration = standard duration × A ÷ S, rounded to the nearest whole day, with a minimum of 2 (1-day tasks stay at 1).
   - Each task starts the working day after its last dependency is due (or the day after kickoff if it only depends on T01/T02). Due = start + new duration − 1.
3. Write `COMPRESSED (was N days)` in the notes of every changed task.
4. If any compressed task is still due on or after T13's start, the plan does not fit. Mark those tasks `DOES NOT FIT – see risks.md`, and change the verdict to "NOT REALISTIC" with the earliest realistic go-live.

## 6. Client checklist dates
Every checklist item's due date must match a task in the plan:
- Items the client **sends** (branding, recruiter list, ATS access, videos…) use the due date of the task where the client sends them.
- Items with no task of their own (for example, names of testers) use the due date of the **last task before** the task that needs them. For example, UAT testers are due with T12, or with T09 if there is no ATS.
- Decisions to take at kickoff use the kickoff date.
