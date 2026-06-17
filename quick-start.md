# Quick Start

Use this when you want the shortest path from ZIP to working repository.

## Option A: Copy Files

1. Open this repository folder.
2. Copy everything inside `files/`.
3. Paste it into the root of your target GitHub repository.
4. If your repository already has matching files, merge them manually.

Recommended first files:

- `BOUNTY-RULES.md`
- `CONTRIBUTING-AI.md`
- `.github/PULL_REQUEST_TEMPLATE.md`
- `.github/ISSUE_TEMPLATE/bounty.yml`
- `MAINTAINER-CANNED-REPLIES.md`

## Option B: Run Installer

macOS / Linux:

```bash
./scripts/install.sh /path/to/your/repo
```

Windows PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1 -TargetRepo C:\path\to\your\repo
```

The installer does not overwrite existing files. If a target file exists, it
creates a `.example` file next to it.

## Create Labels

Open `files/labels.json` and create the labels in your repository.

Minimum useful labels:

- `low-evidence`
- `needs-reproduction`
- `needs-tests`
- `duplicate-pr`
- `bounty: in-review`
- `bounty: accepted`
- `bounty: rejected`

## Try It On The Next PR

When a bounty PR arrives:

1. Check whether the PR template is completed.
2. Confirm the PR links the bounty issue.
3. Look for reproduction or acceptance evidence.
4. Look for test output.
5. Check whether another active PR already solves the same issue.
6. Apply the matching label.
7. Paste a canned reply if the PR is not ready for bounty review.

## Rollback

Delete the files copied from `files/`.

If the installer created `.example` files because your repo already had files,
delete only the `.example` files you do not need.
