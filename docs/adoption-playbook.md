# Adoption Playbook

This playbook helps maintainers introduce Bounty Anti-Slop Kit without turning
the rollout into a fight about AI.

The strongest message is simple:

> We are not trying to guess who used AI. We are making bounty review evidence
> requirements explicit for everyone.

## Good Fit Signals

Adopt the kit when a repository has at least one of these problems:

- bounty issues attract multiple shallow pull requests;
- maintainers spend time asking for reproduction steps after a PR is opened;
- contributors argue about who was first instead of whether the fix is accepted;
- AI-assisted submissions are allowed, but expectations are unclear;
- maintainers want to close duplicate or untested work without rewriting the
  same explanation every time.

## Rollout Sequence

1. Install the files into a branch.
2. Edit `BOUNTY-RULES.md` so it matches the repository's real bounty process.
3. Edit `CONTRIBUTING-AI.md` so the tone fits the community.
4. Review every canned reply and delete any reply the team would not actually
   paste.
5. Open an internal maintainer PR that explains the review problem.
6. Merge only after maintainers agree on the bounty eligibility language.
7. Add one sentence to future bounty issues:

```markdown
Bounty submissions must follow this repository's Bounty Rules and PR template.
A PR is eligible for bounty review only after maintainer acceptance.
```

## Announcement Template

Use a short announcement in the repository after adoption:

```markdown
We added clearer bounty and AI-assisted contribution guidelines.

This does not ban AI-assisted work and it does not try to detect AI-generated
code. It asks every bounty PR to include the same review evidence: linked issue,
scope, reproduction or acceptance evidence, tests/checks run, AI-assistance
disclosure, and bounty eligibility acknowledgement.

The goal is fairer review for serious contributors and less coordination work
for maintainers.
```

## Maintainer Review Standard

When a bounty PR arrives, review in this order:

1. Is the PR linked to an eligible bounty issue?
2. Does the PR include enough evidence to reproduce or verify the change?
3. Is the scope limited to the issue?
4. Are tests or manual checks listed?
5. Did the contributor disclose AI assistance when applicable?
6. Is the PR acceptable to the project?

Do not treat "first opened" as the same thing as "accepted".

## Contributor-Friendly Tone

Avoid language that accuses contributors of cheating. Prefer language that
describes review requirements.

Less useful:

```text
This looks AI-generated and low quality.
```

More useful:

```text
This is not eligible for bounty review yet because it does not include the
required reproduction and test evidence.
```

## Measuring Whether It Helped

After two weeks, compare:

- number of bounty PRs closed as duplicate;
- number of PRs missing reproduction steps;
- maintainer time spent asking for basic evidence;
- number of disputes about bounty eligibility;
- number of serious contributors who completed the template cleanly.

If the kit feels too strict, soften the language before removing the evidence
requirements. The evidence standard is the useful part.

## What Not To Do

- Do not claim this detects AI-generated code.
- Do not imply the template guarantees bounty payment.
- Do not use it to reject good work just because a contributor used AI.
- Do not paste promotional links into unrelated issues or discussions.
- Do not copy the default bounty language without checking platform rules.
