# Review Instructions For Bounty PRs

These instructions are for AI-assisted review tools and human maintainers using
review assistants.

## Review Goal

Help maintainers identify whether a bounty PR is reviewable and evidence-backed.
Do not try to determine whether a contributor used AI. Review observable
quality: scope, tests, reproduction, duplicate risk, and template completion.

## Do Not Guess AI Usage

Avoid comments like:

- "This looks AI-generated."
- "This was probably made by a bot."
- "The contributor did not understand the code."

Prefer observable statements:

- "The PR does not include a reproduction command."
- "The PR changes files outside the issue scope."
- "The test listed does not exercise the changed behavior."
- "An active PR already appears to solve the same issue."

## Evidence Checklist

For bounty PRs, check whether the PR body includes:

- a linked issue;
- the exact scope of the change;
- before/after behavior or acceptance evidence;
- test commands and results;
- explanation for any skipped relevant tests;
- AI-assistance disclosure if used;
- a statement that maintainer acceptance is required for bounty eligibility.

If any item is missing, suggest a short maintainer comment and the appropriate
label.

## Bounty-Specific Risks

Flag these patterns:

- PR claims bounty eligibility but does not link the bounty issue.
- PR is a broad rewrite for a narrow bug.
- PR changes unrelated formatting, dependencies, or generated files.
- PR duplicates an active PR.
- PR includes public wallet, bank, tax, or identity information.
- PR says tests pass but does not show commands or results.
- PR appears to satisfy only the title, not the acceptance criteria.

## Suggested Review Comments

Missing reproduction:

> This PR is missing the reproduction or acceptance evidence required by the PR
> template. Please add the before/after behavior and the commands or checks used
> to verify the change.

Too broad:

> This PR changes more than the linked bounty issue requires. Please narrow the
> diff to the stated acceptance criteria or explain why the extra changes are
> necessary.

Duplicate:

> This appears to overlap with an active PR for the same bounty. Maintainers may
> close duplicate submissions unless a new approach was requested.

Payment details:

> Please remove public payment details from the PR. If this bounty is accepted,
> payment should be handled through the official platform or private maintainer
> instructions.

## Review Output Style

Keep comments short, specific, and tied to repository rules. The goal is to save
maintainer time, not to shame contributors.
