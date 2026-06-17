# Customization Guide

The kit is designed to be copied into a repository and edited. Start with the
defaults, then adjust only what your project actually needs.

## If You Do Not Run Paid Bounties

You can still use the kit for high-traffic good-first-issue queues.

Change wording from:

```text
bounty review
```

to:

```text
maintainer review
```

You may also remove `BOUNTY-RULES.md` and keep only:

- `CONTRIBUTING-AI.md`
- `.github/PULL_REQUEST_TEMPLATE.md`
- `MAINTAINER-CANNED-REPLIES.md`

## If Your Bounty Platform Has Its Own Rules

Keep the platform rules as the source of truth for payment.

Use this kit to clarify repository review expectations:

- required evidence;
- duplicate PR policy;
- test requirements;
- public payment-detail policy;
- maintainer acceptance requirement.

Add a sentence like:

```text
Platform rules apply for payout. Repository maintainers decide whether a PR is
accepted by this project.
```

## If Your Project Bans AI-Assisted Contributions

Edit `CONTRIBUTING-AI.md` before publishing it.

The default kit allows AI assistance with disclosure and verification. If your
project bans AI, replace the opening section with your own policy and keep the
evidence requirements.

## If You Already Have A PR Template

Do not replace it blindly.

Copy these sections into your existing template:

- Reproduction Or Acceptance Evidence
- Tests Or Checks Run
- AI Assistance Disclosure
- Bounty Review
- Risk And Rollback

## If You Want Softer Language

Replace:

```text
may be closed without review
```

with:

```text
may be returned for more information before review
```

This is useful for smaller communities where maintainers want a warmer tone.

## If You Want Stricter Language

Add this to `BOUNTY-RULES.md`:

```text
PRs that do not complete the template may be closed after 7 days without
additional maintainer follow-up.
```

Use strict rules only when you are prepared to enforce them consistently.

## Label Import

`labels.json` is a portable list of suggested labels. You can create them
manually in GitHub or import them with your preferred label tool.

Do not add labels you will not use. Labels are useful only when they map to a
maintainer decision.
