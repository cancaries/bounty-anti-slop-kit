# Contributing

Thanks for considering a contribution to Bounty Anti-Slop Kit.

This project exists to help maintainers create clearer review expectations for
bounty and AI-assisted pull requests. Contributions should make the kit more
practical, fair, and repository-native.

## Good Contributions

Good changes usually:

- improve clarity without adding hostility;
- make templates easier for maintainers to adopt;
- add examples that show real review decisions;
- improve installer safety;
- improve documentation for customization;
- fix broken Markdown, YAML, JSON, or shell behavior.

## Project Principles

Please keep these principles in mind:

- Do not accuse contributors of bad intent.
- Do not claim to detect AI usage.
- Prefer evidence requirements over moral judgments.
- Keep templates short enough to be used.
- Avoid legal claims.
- Make rules visible to contributors.

## Pull Request Checklist

Before opening a PR, please confirm:

- [ ] The change is in scope for this project.
- [ ] Markdown examples render correctly.
- [ ] JSON files parse.
- [ ] Install scripts still avoid overwriting existing files.
- [ ] Any new policy language is neutral and observable.
- [ ] Any disclaimer-sensitive language is reviewed carefully.

## Local Validation

On Windows, you can run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\validate.ps1
```

On macOS or Linux, run:

```bash
./scripts/validate.sh
```

These checks are intentionally lightweight. They validate the package structure,
JSON, Markdown fence balance, and installer behavior.
