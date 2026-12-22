# Power Automate: new starter form to Teams post and Jira ticket

**What it does:** a manager fills in one Microsoft Form. Power Automate posts the details in Teams and raises a Jira ticket by email, so IT hears about every new starter in the same way, with no chasing.
**Built:** 20 Dec 2026, by the IT admin account
**Licence needed:** none extra. Forms, Teams and Outlook are standard connectors included with Microsoft 365.

## The form: "New starter request"
| # | Question | Type |
| --- | --- | --- |
| 1 | New starter's full name | Text, required |
| 2 | Job title | Text, required |
| 3 | Department (Operations, Warehouse, Transport, Sales, Finance) | Choice, required |
| 4 | First day at work | Date, required |
| 5 | Does the new starter need a laptop? | Yes / No, required |

Settings: only people in Mersey Freight Ltd can respond, and their name is recorded, so we know which manager asked.

![Form settings](../screenshots/form-new-starter-settings.jpg)

## The flow: "New starter form - Teams post and Jira ticket"
1. **When a new response is submitted** (Microsoft Forms)
2. **Get response details** (Microsoft Forms)
3. **Post message in a chat or channel** (Teams): Operations team, General channel, with every answer
4. **Send an email (V2)** (Outlook) to the Jira service desk address `support@merseyfreightltd.atlassian.net`. Jira turns emails into tickets ("Emailed request").

![Flow steps](../screenshots/flow-run-steps.jpg)

## Test (real, 20 Dec 2026)
Submitted a test response for a made-up starter: Olivia Grant, Transport Planner, Transport, starting 11 Jan 2027, laptop needed.

| Check | Result |
| --- | --- |
| Flow run | **Succeeded** at 17:35 in 5 seconds. All 4 steps green. |
| Teams | Post in Operations > General from "Workflows" at 17:36 with all the details |
| Jira | **IT-16** "New starter: Olivia Grant starts 2027-01-11" created automatically (Service request, Waiting for support) |

![Run history](../screenshots/flow-run-succeeded.jpg)
![Teams post](../screenshots/flow-teams-post.jpg)

Olivia Grant was a test entry, so on 22 Dec 2026 I added an internal note to IT-16 saying so and resolved it as Done. It had sat in Waiting for support for days, so its first-response SLA shows as breached. Lesson: close test tickets straight away so they don't distort the SLA figures.

![IT-16 resolved](../screenshots/jira-it16-resolved-done.jpg)

## Real problems I hit and fixed
| Problem | What I saw | Fix |
| --- | --- | --- |
| Sign-in pop-ups blocked | "Failed to create OAuth connection: ClientWarning: The browser has blocked the connection authentication popup window." | Connections (Forms, Teams, Outlook) have to be created by clicking "Sign in" yourself, so the pop-up is allowed. |
| No teams to choose from | The Team list in the Teams step showed "No items" | The IT admin account was licensed but not a member of the Operations team. Added it as a member (not owner). |
| Team list still empty after adding | Membership hadn't synced yet | Used "Enter custom value" with the team's ID (same as its Microsoft 365 group ID). The General channel then appeared. |
| Microsoft Forms start screen | The scenario buttons open the form in a new tab, which my browser blocked | Clicked the button myself. |

## Notes and lessons
- The flow runs as the account that built it. In a real company I'd build it with a **service account**, not a person's admin account, so it keeps working when someone leaves.
- Posting to a channel added the **Workflows** app to the Operations team. Teams logs this under Updates.
- Small tidy-up for later: the Teams message shows "Starts:2027-01-11" with no space, and dates come through as yyyy-mm-dd.
- Next step: when the ticket arrives, 1st line follows the new starter process (account, licence, groups, laptop), as in T01.
