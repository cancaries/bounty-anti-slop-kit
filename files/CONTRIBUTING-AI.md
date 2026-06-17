# AI-Assisted Contributions

AI assistance is allowed in this repository when the contributor understands,
verifies, and takes responsibility for the final work.

The goal of this policy is not to ban tools. The goal is to make sure pull
requests are reviewable and maintainable.

## AI Assistance Is Allowed

You may use AI tools to:

- inspect code paths;
- draft tests;
- explain unfamiliar code;
- generate a first-pass patch;
- improve wording in documentation.

You are still responsible for the final submission.

## You Own The Work

Before opening a PR, make sure you can explain:

- what problem the PR solves;
- why the change is scoped correctly;
- what commands or tests verify it;
- what risks remain.

If you cannot explain the change without asking an AI tool again, the PR is not
ready.

## Required Disclosure

Use the PR template to disclose AI assistance.

Good disclosure:

> I used AI assistance to inspect the validation path and draft a regression
> test. I reviewed the final diff, ran the commands listed below, and take
> responsibility for the change.

Weak disclosure:

> AI helped.

Disclosure is not a penalty. It helps reviewers understand how the work was
prepared and what evidence to look for.

## Evidence Required

AI-assisted PRs must meet the same standard as any other PR:

- link the issue;
- keep the scope narrow;
- include reproduction or acceptance evidence;
- include tests or checks run;
- explain any test that could not be run;
- avoid unrelated formatting or broad rewrites.

## Do Not Use Maintainer Comments As Prompt Relay

If a maintainer asks a question, do not paste their comment into an AI tool and
relay the answer back without understanding it.

Instead:

- inspect the code or docs yourself;
- verify the answer;
- update the PR with evidence;
- respond in your own words.

Maintainer review is not a chat interface for another tool.

## What May Be Closed Without Review

Maintainers may close a PR without full review when it:

- does not complete the PR template;
- does not include reproduction or test evidence;
- duplicates an active PR;
- makes a broad rewrite unrelated to the linked issue;
- claims a bounty without satisfying the bounty rules;
- posts private payment details publicly;
- cannot be explained by the contributor.

This applies whether or not AI was used.

## Responsible AI-Assisted PR Checklist

Before submitting, confirm:

- [ ] I understand the final diff.
- [ ] I linked the issue.
- [ ] I kept the change within scope.
- [ ] I ran the listed tests or checks.
- [ ] I disclosed AI assistance if I used it.
- [ ] I checked for active duplicate PRs.
- [ ] I did not include private payment information.
