# Guarded Bounty Issue

This issue gives contributors enough information to submit a reviewable PR and
gives maintainers objective grounds to reject weak submissions.

````markdown
# CLI should return non-zero when config validation fails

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

## Non-Goals

- Do not redesign the config schema.
- Do not rewrite unrelated CLI output.

## Required Evidence

Pull requests must include:

- before/after command output;
- relevant test command and result;
- explanation of the scope of the change.

## Bounty Eligibility

This issue has a USD 25 bounty. A PR is eligible only after maintainer review
and acceptance. The first PR is not automatically the winner. Duplicate,
untested, or broad rewrite PRs may be closed without bounty review.
````

## What Changed

- Contributors know exactly what to prove.
- Maintainers can close duplicate or untested PRs consistently.
- Bounty eligibility is tied to acceptance, not speed.
