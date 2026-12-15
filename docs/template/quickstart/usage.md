<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Usage

## Prerequisites

> [!WARNING]
> Follow the [installation instructions](installation.md) first.

## Overview

1. Create an issue for the task.
1. Create a new branch (`<issue-number>` or similar).
1. (Optional) Adjust the package metadata in `[project]` in `pyproject.toml`;
    `prek` locks and upgrades dependencies (at least a week old) on every
    commit.
1. Write code in `/src/<project_name>` and tests in `/tests`.
1. Use `git add`, `git commit` (with [semver](https://semver.org/) messages),
    and `git push`.
1. __`prek` guides you through the process.__
1. Create a pull request with a [semver](https://semver.org/) title.
1. Wait for CI checks and code review approval.

> [!TIP]
> See [CONTRIBUTING.md](../../CONTRIBUTING.md) for details.

## Git workflow

`opentemplate` follows an extended [GitHub Flow](https://docs.github.com/en/get-started/using-github/github-flow):

1. Create or pick up an issue (task tracker).
1. Create a branch (`<issue-number>` or similar) to track changes.
1. Push your changes to the remote repository.
1. Open a pull request (the PR title must follow [semver](https://semver.org/),
    for example `feat: add feature` or `fix: bugfix`).

Rulesets protect the `main` branch, which must always stay releasable.

> [!NOTE]
> If a PR has more than one commit, its type must match the most significant
> one (breaking `feat` > breaking `fix` > `feat` > `fix`).

> [!TIP]
> The [`GitHub CLI`](https://cli.github.com/) simplifies this process.
> __A future extension will make it easier.__

## Programming

### Source code

Place project source code in `src/<project_name>` or at least
`src` (for example, `src/infrastructure`).
Some exceptions apply (such as `Dockerfile` and `Makefile`).

> [!NOTE]
> Before every commit and push, `prek` runs checks
> for code quality and style.

### Project metadata

Declare package metadata in `[project]` in `pyproject.toml`.

Add runtime dependencies to `[project].dependencies`,
keywords to `[project].keywords`, and classifiers to `[project].classifiers`.

### Tests

Put tests in `/tests`. The default framework is `pytest`, but
you can change it in the `dev-test` section of `pyproject.toml`.

Key considerations:

- `100%` test coverage is the default (recommended).
- The template encourages fuzzing
    ([Open Source Security Foundation Scorecard](https://github.com/ossf/scorecard/blob/main/docs/checks.md#fuzzing))
    and includes [`hypothesis`](https://hypothesis.readthedocs.io/en/latest/)
    by default.

> [!NOTE]
> `opentemplate` does not enforce a specific testing method
> (such as test-driven or behavior-driven development).

### Agent skills

- `src/<project_name>/.agents/skills` holds the
    [agent skill](https://agentskills.io) for your package, shipped to
    `PyPI`; describe there how agents use your package.
- Put dev skills in `.agents/skills/<name>/SKILL.md` and commit them.
- `uv run poe setup` links skills shipped by installed packages into
    `.agents/skills` as gitignored symlinks; rerun it after you change
    dependencies.

## Commits

`opentemplate` follows simplified [semver](https://semver.org/):

- Allowed types: `fix`, `feat`, `BREAKING CHANGE`.
- No scopes (for example, `feat(actions): ...` is wrong).

Commits must be:

- `Signed-off`, to accept the [Developer Certificate of Origin](https://developercertificate.org/).
- Signed with GPG, SSH, S/MIME, or [`gitsign`](https://github.com/sigstore/gitsign)
    ([learn more](https://docs.github.com/en/authentication/managing-commit-signature-verification/signing-commits)).

## Pull requests

The most significant commit type sets the pull request type:

- `BREAKING CHANGE` > `feat` > `fix`.
- The `Labeler` workflow adds scope labels to pull requests (you can add
    more labels manually).

> [!WARNING]
> Predefined labels exist; do not create new ones unless you need them.

CI tests each pull request (as in local tests).
Depending on the repository type and security settings, a pull request
needs up to two reviewers (set during [installation](installation.md)).

## Code sources

- `pyproject.toml`
- `project/`
- `.agents/`
- `prek.toml`
- `.github/label-path.yml`
- `/.github/workflows/template-setup.yml`
- `.github/workflows/tests.yml`
