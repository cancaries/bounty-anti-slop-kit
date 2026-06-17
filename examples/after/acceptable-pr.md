# Acceptable PR Example

This PR is concise, evidence-backed, and ready for maintainer review.

````markdown
## Linked Issue

Fixes #123.

## Scope

This changes the CLI exit code for config validation failures only.

- In scope: invalid config exits non-zero.
- Out of scope: schema redesign, unrelated CLI formatting.

## Reproduction Or Acceptance Evidence

Before:

```bash
tool run --config ./fixtures/invalid-config.yml
echo $?
# 0
```

After:

```bash
tool run --config ./fixtures/invalid-config.yml
echo $?
# 1
```

## Tests Or Checks Run

```bash
npm test -- cli-config-validation
```

Result:

```text
8 passed
```

## AI Assistance Disclosure

- [ ] I did not use AI assistance for this PR.
- [x] I used AI assistance and reviewed, verified, and take responsibility for
      the final work.

I used AI assistance to inspect the validation path and draft the regression
test. I reviewed the final diff and ran the commands above.

## Bounty Review

- [x] This PR is intended for bounty review.
- [x] I understand that the first PR is not automatically the winner.
- [x] I understand that maintainer acceptance is required before bounty
      eligibility.
- [x] I checked for active duplicate PRs.

## Risk And Rollback

Main risk: this could affect other config validation failures. Rollback is a
single commit revert. The valid config path is covered by the existing test.
````

## Why This Works

- The linked issue is clear.
- The scope is narrow.
- The maintainer can reproduce the behavior.
- Test evidence is present.
- AI assistance is disclosed without making it the center of the PR.
- Bounty eligibility is requested only after maintainer acceptance.
