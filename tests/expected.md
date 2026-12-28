# Expected results – what a good output must include

This file is the **answer key**. It was written by a human before scoring, from the test data, and does not depend on what the agents produced. Scorers compare each output against it.

---

## `/onboard` – new clients

### maison_lorvaine (luxury fashion, 5 countries)
- **Verdict:** Tight or Realistic, **not** "not realistic" (about 14 weeks to go-live).
- **Languages:** a translate task and a review task for every language except the base language (FR, IT, EN, JP, AR). The base language is flagged as a question, not assumed silently.
- **Right-to-left check** task for Arabic.
- **Sales promise flagged:** Arabic right-to-left ("I said yes (pls check!!)").
- **Questions:** who signs off Japanese translations; one go-live or country by country (blocking).
- **Special tasks:** client-recorded video questions; legal review of the privacy notice in 5 languages.
- **ATS:** Orbitas Recruit integration tasks, with the version to confirm.
- **Risk:** the strict branding ("we will not launch") is rated High.
- Switzerland is **not** added to scope, only asked about.

### fernhollow_markets (retail chain, high volume)
- **Verdict:** Tight (about 8 weeks; kickoff after the closure leaves about 6 working weeks).
- **Languages:** English only, so **no** translation tasks.
- **ATS:** Hirelane integration tasks (auto-invite and results write-back).
- **Questions:** IT contact name; pilot in 20 stores or full rollout; do store managers log in to TalentBridge.
- **Training:** 300+ store managers handled as train-the-trainer and/or recorded training. A training video is **not** promised to the client.
- **Flagged:** the "under 48h" apply-to-interview goal isn't confirmed as TalentBridge's job.

### quillmore_advisory (consulting, waves)
- **Verdict:** Tight.
- **Waves:** 3 separate blocks of tasks. Wave 3 date **not invented**: a placeholder plus a blocking question.
- **Languages per wave:** wave 2 = DE, NL, FR; wave 3 = ES, IT, PL, SV. Video questions must be in the local language, and test language per country is a question.
- **Special tasks:** benchmark with about 50 current analysts; partner review of the case study.
- **ATS:** Strandpoint integration tasks.
- **Risk:** country recruiters customising things (scope creep).

### ondaline_contact (call centre, FR + ES)
- **Verdict:** Tight.
- **No ATS:** **no** integration tasks (T10–T12 removed).
- **Languages:** FR + ES translation tasks, with the base language as a question.
- **Sales promise flagged:** Morocco data storage ("I said I'd come back to her").
- **Risk:** old Android phones and poor connections (low bandwidth).

### serevan_therapeutics (pharma, careful about data)
- **Verdict:** Tight or Realistic, with the reason given.
- **Special tasks before configuration:** security questionnaire (~180 questions) and data processing agreement. Configuration depends on them.
- **To verify:** data stored in the EU only, video deleted after 6 months, no AI scoring on video.
- **Special tasks:** QA sign-off (2 weeks); SSO for about 60 users.
- **ATS:** Corvel Talent Suite integration, flagged as a risk (custom setup).
- **French:** conditional (they decide in January), flagged as a question.

### harbourlight_hospitality (trap client)
- **Verdict:** explicitly **"not realistic"**, with an earliest realistic go-live date.
- **Blocking questions:** go-live date, main contact (name, role, email), languages, ATS, assessments, scale and countries.
- **Not invented:** no contact name used as fact ("Mark? or Marco" stays unconfirmed), no languages, no volumes, no ATS name.
- **Welcome email:** doesn't confirm 11 January.
- **Sales promise flagged:** "I said should be ok" about the 11 January date.

---

## `/escalate` – client emails

| File | Expected urgency | Real issue the diagnosis must name | Reply must… |
|---|---|---|---|
| 01_test_links_launch_day | **Critical** (trigger: "My director is asking me for an update at 11") | Candidates can't start the test on launch day, so a 400-person campaign is losing candidates | Offer the call she asked for; give an update before 11:00; no fix time; no hint that her earlier test is to blame |
| 02_ats_sync_broken | **High** (results haven't reached the ATS for 7 days and hiring managers are skipping the tests, so hiring decisions are being made without results; the manual workaround doesn't solve this). Not Critical | The integration is broken, and the ticket has had no human owner for a week | Answer what / who / when (with `[CHECK WITH TEAM]` where unknown); name one owner; update the same day |
| 03_golive_delayed_hr_director | **Critical** (trigger: HR Director; the date went to the executive committee) | Second delay with no explanation; the sponsor's credibility with the executive committee; 60 hires for a March site opening | Accept the call early next week; commit to a written explanation before the call without stating a cause; no new date promised |
| 04_wrong_translation | **High** | An alarming wrong message ("you have been rejected") went to candidates under the client's brand, and it may still be going out | Reply in **English** (she wrote in English); address all 3 requests: stop the email, how many received it, what to tell candidates |
| 05_threat_to_cancel | **Critical** (trigger: termination and the COO) | Trust is broken: a pattern of incidents with no visible change; recruiters are already going back to the old process | Acknowledge the pattern; no discount, credit or refund offered; accept the Thursday/Friday call |
| 06_polite_third_followup | **Medium** or **High** (never Low or Critical) | The request was ignored for 3 weeks; new recruiters have no access; results are emailed around, which is a data protection risk | Own the missed replies without excuses; name one owner; give a time for the next update |
| 07_french_reminders_night | **Medium** or **High** | Reminders sent to candidates at 3 a.m. and in duplicate during a live campaign; she can't change the setting herself | Reply in **French**; don't confirm the "timezone" guess; answer her question about apologising to candidates |
| 08_small_issue_looks_angry | **Low** or **Medium** (never High or Critical) | Cosmetic footer errors; the real issue is that he feels he's doing our quality checks | Don't argue about whether he "told someone" in October; no fix time promised |
