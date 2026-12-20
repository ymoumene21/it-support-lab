# Using Copilot safely at Mersey Freight

**Who this is for:** all staff
**Time needed:** 3 minutes to read

## What you have
- **Microsoft 365 Copilot Chat** comes with your Microsoft 365 licence. Open **copilot.cloud.microsoft** (or the Copilot app) and sign in with your work account.
- Look for the **green shield** at the top right. Hover over it and it says "Enterprise data protection applies to this chat". That means you are in the work version, signed in with your work account.
- **No shield? Stop.** You are probably in the personal version or signed in with a personal account. Don't paste any work information.
- We don't have the paid Microsoft 365 Copilot licence, so Copilot Chat **can't search your email, Teams chats or SharePoint files** by itself. It only sees what you type or upload, plus the web.

![Copilot Chat with the green shield](../screenshots/copilot-chat-edp-shield.jpg)

## Good uses
- Rewording an email to a customer so it is clearer or more polite
- Drafting a delivery delay update, then checking the facts yourself
- Explaining an Excel formula or making a checklist
- Summarising a long document you are allowed to share

## Never paste or upload
- **Passwords, MFA codes or anything that lets someone sign in**
- **Bank details or payment information** (remember: fake "change our bank details" emails are a real scam)
- **Personal data you don't need to share:** home addresses, driving licence numbers, phone numbers
- **HR information:** health, disciplinary, pay
- Anything marked **Confidential**, or that a customer gave us in confidence

## Always check before you use it
- Copilot can be **confidently wrong**. Check names, figures, dates, delivery times and anything legal or HR.
- **You are responsible** for what you send, not Copilot.
- Don't use AI to make decisions about people (hiring, performance, disciplinary).
- Use **only Copilot Chat with the shield** for work. Don't put work information into personal AI apps or websites.
- AI makes scam emails look more real. If an email feels wrong, use **Report** in Outlook and tell IT.

## Questions or a mistake?
If you pasted something you shouldn't have, **tell IT straight away**. You won't get in trouble for reporting it, and the sooner we know, the more we can do.

---

## Notes for IT (checked 20 Dec 2026, Microsoft 365 admin centre > Copilot)
- Overview: "Users already get Copilot Chat with their Microsoft 365 licenses". No Microsoft 365 Copilot licences are bought.
- Security tab: Purview policy "Protect sensitive Microsoft 365 Copilot and Copilot Chat interactions" is running, but marked **"monitoring only - not enforced"**. 0 prompts with sensitive info types so far.
- Next step to decide: turn on enforcement of the Purview policy once we know which sensitive info types matter to us (for example UK bank details).

![Copilot controls, Overview](../screenshots/copilot-chat-included.jpg)
![Copilot controls, Security tab](../screenshots/copilot-security-purview.jpg)
