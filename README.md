# Implementation Assistant

Two AI agents for the client-facing side of a SaaS company: one **onboards new clients**, and one **handles escalations from upset clients**. They run as Claude Code commands. There is no code to install and no API key; it's just instruction files that Claude Code follows.

> All companies, people and data in this project are **fictional**.

---

## The problem

**`/onboard`: every new client starts with the same busywork.**
After a deal is signed, the Implementation Manager gets messy sales notes and has to build a kickoff agenda, a project plan, a welcome email and a list of what the client must send. Doing it from scratch takes hours, and things get missed: an unchecked sales promise, a missing contact, a go-live date that can't work.

**`/escalate`: angry emails get answered badly under stress.**
When an upset client writes, people reply too fast or too defensively, or promise things they can't deliver (a fix "by tonight", a discount). The manager often hears about it too late.

## How it works

```mermaid
flowchart LR
    A["Messy sales notes<br/>data/new_clients/*.md"] --> B["/onboard"]
    B --> C["Kickoff kit<br/>agenda · project plan · welcome email<br/>client checklist · risks"]

    D["Angry client email<br/>data/escalations/*.md"] --> E["/escalate"]
    E --> F["Diagnosis + urgency<br/>Reply draft<br/>Note to manager<br/>Watch-outs"]

    C --> H{{"Human review<br/>nothing is sent"}}
    F --> H
```

Each agent is a **Claude Code skill**: a plain-English instruction file in `.claude/skills/<name>/SKILL.md`. Typing the command tells Claude Code to read that file and follow it step by step. The skills are told to read files, write drafts and never send anything. This is an instruction, not a technical lock, so a person still reviews every draft.

## How to use it
1. Clone this repository and open the folder in [Claude Code](https://claude.com/claude-code).
2. Type one of these commands:

```
/onboard data/new_clients/maison_lorvaine.md
```

```
/escalate data/escalations/05_threat_to_cancel.md
```

3. Read the drafts in `outputs/onboarding/<client>/` or `outputs/escalations/<email>.md`.

To try your own case, add a notes file or an email to the `data/` folders and run the command on it.

## Example: input → output (short excerpts)

### `/onboard` on the "trap" client
**Input**: sales notes (`data/new_clients/harbourlight_hospitality.md`):
> want to go live 11 JANUARY!!! they want to start hiring right after new year. I said should be ok
> contact: was talking to someone from HR, I think Mark? or Marco.
> languages: "the usual ones" – didn't ask which

**Output**: `outputs/onboarding/harbourlight_hospitality/risks.md`:
> **Verdict:** NOT REALISTIC
> This timeline is not realistic. The client asked for 11 January, which is under 6 weeks away […] The earliest realistic go-live is **Wednesday 2027-03-10** […] The plan is built on that date.

The agent doesn't invent a contact name or a list of languages. Both become blocking questions for the client, and "I said should be ok" is flagged as a sales promise to check.

### `/escalate` on an email that only *looks* serious
**Input**: `data/escalations/08_small_issue_looks_angry.md`:
> Subject: RE: candidate invitation email – NOT ACCEPTABLE!!!
> I have just looked at the invitation email candidates are receiving and the footer still says "© 2025" !!!

**Output**: `outputs/escalations/08_small_issue_looks_angry.md`:
> **Urgency:** Low, because both issues are cosmetic and quick to fix […] the capitals and "!!!" don't raise it.

> You're right: an outdated year and a link to your old careers page in the invitation footer isn't how Tolbury should come across to candidates, and you shouldn't have to spot it yourself. I'm sorry. […] When both corrections will be live: [CHECK WITH TEAM]. […] I'll update you by 12:00 tomorrow (Friday 5 February).

## Results: I tested it, I didn't just trust it
**Before** scoring, I had AI draft an answer key (`tests/expected.md`), which I checked, and yes/no checklists (`tests/checklist_*.md`). Then I had every output scored by an independent AI reviewer that didn't write it, and ran automatic checks for dates, word counts and promise words (`tests/check_*.sh`). After round 1, I improved the instructions **once**, reran everything, and scored it again with new reviewers.

| Agent | Test cases | Round 1 | Round 2 (after improving the instructions) |
|---|---|---|---|
| `/onboard` | 6 clients, 16 checks each | 90% | **92%** (strict); 96% as scored |
| `/escalate` | 8 emails, 14 checks each | 96% | **100%** |

The main finding was that **most failures came from gaps in my own instructions**, not from the AI ignoring them. When several runs solved the same problem in different ways, that pointed to an unclear rule. Full details, including what I changed, why, and what is still not perfect, are in **[RESULTS.md](RESULTS.md)**.

## Guardrails
- **No sending.** Both agents only write draft files. Every escalation draft starts with "DRAFT – not sent".
- **No invented information.** Missing facts become `[TO CONFIRM]` and a question for the client. They are never guessed.
- **No promises.** Refunds, discounts, features, fix dates and root causes are written as `[CHECK WITH TEAM]`. The only time commitment is when the next update will come.
- **No blame.** Not the client, not a colleague, not "the system".
- **Human review.** A person reads and edits everything before anything reaches a client. Each output ends with a reminder to do so.
- **Started by a person.** The skills only run when someone types the command. Reading files and writing drafts is pre-approved; for other actions, Claude Code's normal permission settings apply.

## Project structure
```
.claude/skills/onboard/SKILL.md     the /onboard agent
.claude/skills/escalate/SKILL.md    the /escalate agent
templates/onboarding/               layouts for the 5 onboarding files + project plan guide
data/new_clients/                   7 fictional client notes (6 scored, including one "trap" client; 1 extra, not scored)
data/escalations/                   9 fictional client emails (8 scored, including one in French; 1 extra, not scored)
outputs/                            latest drafts (round 2, plus the extra client); outputs/_round1/ = before
tests/                              checklists, answer key, check scripts, score sheets
RESULTS.md                          scores before and after, and what changed
```

---

*All company names, people, emails and data in this repository are fictional and created for this project. Any resemblance to real companies or people is unintended.*
