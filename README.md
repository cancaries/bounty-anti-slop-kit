# Bounty Anti-Slop Kit

Stop bounty issues from turning into AI PR races.

Bounty Anti-Slop Kit is a small GitHub maintainer kit for repositories that run
public bounties, good-first-issue programs, or paid bug queues. It gives you
repo-ready templates, rules, labels, canned replies, and optional checks so
contributors know what evidence is required before a PR is eligible for bounty
review.

This kit is not an AI detector. It does not try to guess whether a contributor
used AI. It makes review standards visible: linked issue, clear scope,
reproduction, tests, AI-assistance disclosure, and bounty eligibility rules.

## Who This Is For

Use this kit if:

- you maintain a public GitHub repository;
- you attach bounties to issues or receive drive-by PRs;
- you want to allow responsible AI-assisted work;
- you need a fair way to close duplicate, untested, or low-evidence PRs;
- you do not want to install a hosted service just to clarify contribution
  rules.

Do not use this kit if:

- you need a full anti-spam GitHub App;
- you want to ban all AI-assisted contributions;
- you need legal payment terms;
- you expect automation to eliminate all low-quality submissions.

## What You Get

```text
bounty-anti-slop-kit/
  LICENSE
  DISCLAIMER.md
  CONTRIBUTING.md
  SECURITY.md
  CODE_OF_CONDUCT.md
  PROJECT_SCOPE.md
  SUPPORT.md
  VERSION.txt
  files/
    BOUNTY-RULES.md
    CONTRIBUTING-AI.md
    MAINTAINER-CANNED-REPLIES.md
    labels.json
    .github/
      PULL_REQUEST_TEMPLATE.md
      ISSUE_TEMPLATE/bounty.yml
      copilot-instructions.md
      workflows/pr-evidence-check.yml.example
  examples/
    before/
    after/
  scripts/
    install.sh
    install.ps1
    validate.sh
    validate.ps1
  docs/
    index.html
    demo.md
    adoption-playbook.md
    customization-guide.md
    limitations.md
  .github/
    workflows/validate.yml
```

## Install In 5 Minutes

You can install manually or with a script.

### Option A: Manual Install

Copy the contents of `files/` into the root of your target repository.

If your repository already has a file with the same name, compare the kit file
before replacing anything. The files are designed to be edited.

### Option B: Script Install

From inside this repository folder, run one of:

```bash
./scripts/install.sh /path/to/your/repo
```

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -TargetRepo C:\path\to\your\repo
```

The installers copy files from `files/` into the target repository. They do not
call external APIs and do not require GitHub tokens. If a target file already
exists, the installer writes a `.example` file instead of overwriting it.

## Recommended First Test

After installing, open your repository and check:

1. `.github/PULL_REQUEST_TEMPLATE.md` appears when creating a PR.
2. `.github/ISSUE_TEMPLATE/bounty.yml` appears when creating a new issue.
3. `BOUNTY-RULES.md` explains eligibility clearly.
4. `CONTRIBUTING-AI.md` allows AI assistance but requires responsibility.
5. `MAINTAINER-CANNED-REPLIES.md` has a reply you would actually paste.

Then read:

- `docs/demo.md`
- `docs/adoption-playbook.md`
- `examples/before/weak-bounty-issue.md`
- `examples/after/guarded-bounty-issue.md`
- `examples/after/acceptable-pr.md`

Those files show the behavior this kit is meant to create.

## How To Use On The Next PR

When a bounty PR arrives, ask three questions:

1. Is this reviewable?
2. Is this eligible for bounty consideration?
3. Is this accepted by the project?

Use labels from `labels.json` to mark the state. If the PR is missing basic
evidence, paste a reply from `MAINTAINER-CANNED-REPLIES.md` instead of writing a
new explanation from scratch.

## Optional Automation

`files/.github/workflows/pr-evidence-check.yml.example` is intentionally
conservative. It checks whether required PR template headings exist. By default,
it is an example file and should be reviewed before enabling.

To enable it, rename:

```text
pr-evidence-check.yml.example
```

to:

```text
pr-evidence-check.yml
```

## How To Undo

Remove the files copied from `files/`:

- `BOUNTY-RULES.md`
- `CONTRIBUTING-AI.md`
- `MAINTAINER-CANNED-REPLIES.md`
- `labels.json`
- `.github/PULL_REQUEST_TEMPLATE.md`
- `.github/ISSUE_TEMPLATE/bounty.yml`
- `.github/copilot-instructions.md`
- `.github/workflows/pr-evidence-check.yml.example`
- `.github/workflows/pr-evidence-check.yml` if you enabled the optional
  workflow

If the installer created `.example` files because your repo already had files,
delete only the `.example` files you do not want.

## Development

Run lightweight validation before opening a PR:

```bash
./scripts/validate.sh
```

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\validate.ps1
```

## Limitations

This kit reduces ambiguity. It does not remove every bad PR.

It cannot:

- prove whether AI was used;
- stop all spam;
- guarantee bounty payment;
- replace platform rules from Algora, BountyHub, BOSS, or similar services;
- provide legal advice;
- decide which PR should be merged.

It can:

- make bounty rules visible;
- require evidence before review;
- give maintainers consistent labels and replies;
- make duplicate PRs easier to close fairly;
- let serious AI-assisted contributors know the bar.

## Suggested Launch Policy

Add this sentence to bounty issues after installation:

> Bounty submissions must follow this repository's Bounty Rules and PR template.
> A PR is eligible for bounty review only after maintainer acceptance.

That single sentence helps contributors understand that speed alone is not the
standard.

## Disclaimer

Read [DISCLAIMER.md](DISCLAIMER.md) before adopting the kit. This project is not
legal advice, does not detect AI-generated code, does not guarantee bounty
payment, and does not replace any bounty platform's terms.

## Support

For bugs and documentation issues, open a GitHub issue. For commercial help
customizing the kit for a repository, see [SUPPORT.md](SUPPORT.md).

## License

MIT. See [LICENSE](LICENSE).
