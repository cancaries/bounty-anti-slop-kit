# Demo: From Bounty Race To Evidence-First Review

This demo shows the core problem Bounty Anti-Slop Kit is designed to solve.

The kit does not detect AI-generated code. It makes bounty pull requests easier
to review by requiring observable evidence.

## The Weak Version

A maintainer opens a small bounty issue:

```markdown
# CLI should return non-zero when config validation fails

The CLI currently exits 0 when config validation fails.

Bounty: $25
```

Then a pull request arrives:

```markdown
## Summary

Fixed config validation exit code.

## Changes

- Updated error handling
- Improved validation
- Added better messages
```

This looks plausible, but it does not answer the review questions that matter:

- What command reproduces the bug?
- What was the result before?
- What changed after?
- What test was run?
- Is this duplicate of another active PR?
- Is the PR requesting bounty review?

Now the maintainer has to do coordination work before they can do code review.

## The Guarded Version

With the kit installed, the bounty issue asks for evidence up front:

````markdown
## Problem

The CLI returns exit code 0 when config validation fails.

## Reproduction

```bash
tool run --config ./fixtures/invalid-config.yml
echo $?
```

Current result:

```text
0
```

Expected result:

```text
1
```

## Acceptance Criteria

- The command exits non-zero for invalid config.
- The existing valid config path still exits 0.
- A regression test covers the invalid config case.
- The change is limited to CLI/config validation behavior.

## Bounty Eligibility

This issue has a USD 25 bounty. A PR is eligible only after maintainer review
and acceptance. The first PR is not automatically the winner. Duplicate,
untested, or broad rewrite PRs may be closed without bounty review.
````

The PR template then asks for:

- linked issue;
- scope;
- reproduction or acceptance evidence;
- tests or checks run;
- AI assistance disclosure;
- bounty review acknowledgement;
- risk and rollback note.

## The Maintainer Outcome

When a low-evidence PR arrives, the maintainer can apply:

- `low-evidence`
- `needs-reproduction`
- `needs-tests`

Then paste:

```markdown
Thanks for the PR. I cannot review this for the bounty yet because it does not
include the required reproduction and test evidence from the PR template.

Please update the PR with:

- the failing command or case before the change;
- the result after the change;
- the exact tests or checks you ran;
- confirmation that the change is limited to the linked issue.

Until then, this is not eligible for bounty review.
```

The maintainer is no longer inventing rules in the middle of a conflict. The
rules were visible before the PR was opened.

## The Contributor Outcome

Serious contributors also benefit:

- AI assistance is not banned.
- The evidence bar is clear.
- Bounty eligibility is not arbitrary.
- A complete PR has a better chance of being reviewed.

## Try It

Install the kit into a test repository:

```bash
./scripts/install.sh /path/to/test-repo
```

or on Windows:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -TargetRepo C:\path\to\test-repo
```

Then create a bounty issue and a test PR to see how the templates change the
review flow.
