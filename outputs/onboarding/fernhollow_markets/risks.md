# Risks and open questions – Fernhollow Markets

**Prepared on:** 2026-12-21 · **Target go-live:** 2027-02-15

## Timeline check
- **Weeks between today and go-live:** 8 (2026-12-21 to 2027-02-15; includes the TalentBridge closure 24 Dec – 1 Jan)
- **Standard implementation:** 6–10 weeks (scope is light on content – 1 assessment and English only – but includes a two-way Hirelane integration and training for 300+ store managers)
- **Verdict:** Tight
- Go-live is more than 6 weeks away, so we plan for the client's date of 15 Feb 2027. But kickoff can only happen on 2027-01-06, after the holiday closure, so the plan had to be compressed: configuration, integration and email approval tasks now have 2–4 days instead of 3–10 (see `project_plan.csv`). The plan still fits, with no slack before user acceptance testing starts on 2027-01-19.

## Top risks
| # | Risk | Evidence from the notes | Severity | How we reduce it | Owner |
|---|---|---|---|---|---|
| R1 | Compressed plan with a fixed deadline: all setup work must fit between kickoff (6 Jan) and the start of testing (19 Jan). Any late item from the client moves go-live into the Easter peak. | "go-live: 15 Feb 2027 hard deadline, easter hiring starts end of Feb" | High | Agree owners and the 2-day turnarounds at kickoff; send the checklist the same day; short check-ins during 7–18 Jan; agree a go / no-go rule early. | Both |
| R2 | Hirelane integration has the least time and no technical owner yet. Auto-invite and results write-back must both work before 18 Jan. | "they want auto invite to assessment when candidate applies + results back into Hirelane"; IT contact: "someone from their IT team" – Dean will send name | High | Get the IT contact's name before or at kickoff; request sandbox access on 6 Jan (due 8 Jan); confirm the fields to map at kickoff. | Both |
| R3 | Rollout scope is unclear: a pilot would change the plan into two waves. We planned one go-live for all stores. | "Dean mentioned 'maybe pilot in 20 stores first' then said no just go everywhere. to clarify" | High | Blocking decision at kickoff (Q1). If a pilot is confirmed, re-plan as wave 1 (pilot) and wave 2 (full rollout). | Client |
| R4 | Training 300+ store managers to read results in a short window; the client asked for a video instead of live sessions, which is not agreed. | "they want to train 300+ store managers to read results. Dean asked if we can do 'a video or something' instead of live sessions" | Medium | Plan a train-the-trainer session (5–8 Feb). Record an internal training video. Agree the training format at kickoff before offering anything. | TalentBridge |
| R5 | Store manager access is unclear. This changes the user list, accounts and what the training covers. | "do store managers get a TalentBridge login or only see results in Hirelane?" | Medium | Decide at kickoff (Q3), before the user list is due on 8 Jan. | Client |
| R6 | Speed expectation may go beyond what the assessment step controls (interview booking happens outside the assessment). | "candidate should apply, test, and get an interview slot in under 48h" | Medium | Clarify at kickoff which steps TalentBridge covers and which sit in Hirelane or with store managers; don't commit to the 48h target until checked. | Both |
| R7 | Irish public holiday in the last 2 weeks before go-live (St Brigid's Day, Monday 1 Feb 2027). Irish stores' testers or trainers may be unavailable. Dates not moved. | "~310 stores across UK + Ireland" | Low | Check availability of Irish-based people for 1 Feb at kickoff. | Client |

## Questions for the client
| # | Question | Why it matters | Blocks the plan? |
|---|---|---|---|
| Q1 | Do you want a pilot in 20 stores first, or one go-live in all ~310 stores? | A confirmed pilot turns the plan into two waves with different dates. | Yes |
| Q2 | Who is the technical contact in your IT team for the Hirelane integration? | Sandbox access and the technical contact are due on 2027-01-08; integration can't start without them. | Yes |
| Q3 | Will store managers get a TalentBridge login, or only see results in Hirelane? | Changes the user list (due 2027-01-08), account set-up, the integration fields and the training content. | Yes |
| Q4 | What should go back into Hirelane (score, report, status) and on which job requisitions / fields? | Needed to configure the integration (2027-01-11 to 2027-01-14). | No |
| Q5 | For the "under 48h" goal: who books interview slots, and in which tool? | Tells us which part of the 48h journey TalentBridge is responsible for. | No |
| Q6 | How would you like the 300+ store managers trained? Who would attend a train-the-trainer session? | Training format is not agreed; a video was asked about but not confirmed. | No |
| Q7 | Can you confirm the team leader assessment is out of scope for this go-live? | Keeps scope to 1 short assessment for all store roles. | No |
| Q8 | Who will test everything during user acceptance testing (19–25 Jan) and who gives the final go / no-go (8 Feb)? | Testers are needed by 2027-01-18. | No |
| Q9 | Will any Irish-based testers or trainers be off on Monday 1 Feb 2027 (St Brigid's Day)? | Falls during fixing and training preparation. | No |

## Things sales promised that we must check
- None found. (Dean's request for "a video or something" for training was a question, not a commitment; it is handled under R4 and Q6.)

## Assumptions
- **Kickoff date:** "at least 5 working days after today" read as the 5th working day after 2026-12-21, skipping the closure: 22 Dec, 23 Dec, 4 Jan, 5 Jan, 6 Jan → kickoff 2027-01-06.
- **G-7w (28 Dec) falls in the closure,** so it moves to the previous working day, 2026-12-23 (only matters before compression).
- **Single go-live:** the pilot is unclear, so per the guide we plan one go-live and ask a blocking question (Q1).
- **Train-the-trainer keeps ID T16** because it replaces the recruiter training task; the new internal "Record training video" task is T20. The video is internal only and is not offered to the client.
- **"Starts the working day after its dependencies"** is read as "no earlier than". Tasks with fixed guide dates (e.g. T17, T16, T20) keep their guide due dates even when that leaves a gap after their dependencies.
- **Compression:** T01/T02 are not compressed. S counted from the earliest uncompressed start (T06, 2026-12-10) to 2027-01-18, skipping the closure = 21 working days; A = 7–18 Jan = 8 working days. T08 (3 × 8/21 = 1.1) raised to the minimum of 2 days.
- **No "Confirm which ATS" task:** the ATS is named (Hirelane) and the integration needs are described; only the technical contact is missing (Q2).
- **Checklist item "fields to map"** has no task of its own; it is due with T10 (2027-01-08), the last task before T11 which needs it.
- **St Brigid's Day (1 Feb 2027)** is taken from the Irish public holiday calendar (first Monday in February), not from the notes.
