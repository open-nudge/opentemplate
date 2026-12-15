<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Contributing guide

## Table of contents

- [General](#general)
- [Non-code contributions](#non-code-contributions)
- [Code contributions](#code-contributions)
    - [Prerequisites](#prerequisites)
    - [Environment setup](#environment-setup)
    - [Source code](#source-code)
    - [Make changes](#make-changes)
    - [Commit changes](#commit-changes)
    - [Create a pull request](#create-a-pull-request)
    - [Merge pull requests](#merge-pull-requests)
- [Code style](#code-style)
- [Releases](#releases)

## General

We welcome all contributions from the community.
Adhere to [Code of Conduct](./CODE_OF_CONDUCT.md) at all times.

## Non-code contributions

We welcome non-code contributions as well. If you have any suggestions,
ideas, or want to report a bug, follow these steps:

1. Check the [open issues](https://github.com/open-nudge/opentemplate/issues)
    to see if someone reported a similar issue or asked for a similar feature.
1. If the issue exists, upvote it and share more information
    in a comment (such as use cases or examples).
1. If the issue does not exist, create a new one from the
    [Issues Templates](https://github.com/open-nudge/opentemplate/issues/new/choose)
    tab.
1. Complete the template you chose.

## Code contributions

### Prerequisites

1. Read [ROADMAP](ROADMAP.md) to understand the project's goals.
1. Read the Developer's Certificate of Origin (DCO) in [DCO.md](DCO.md)
    (you must sign off your PRs).
1. Read [LICENSE](LICENSE).
1. Follow the steps in [Non-code contributions](#non-code-contributions)
    and report a bug or ask for a feature.
1. Fork the repository
    (see [how to fork a repository](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/fork-a-repo)).

### Environment setup

Prerequisites (one-time setup):

1. Check that Python 3.x is available (as `python3` or `python`)
1. Install `uv` (see [official installation instructions](https://docs.astral.sh/uv/getting-started/installation/))

Change to the cloned directory and run:

```bash
uv run poe setup
```

> [!TIP]
> The setup installs dependencies into the `.venv` virtual environment;
> point your IDE to it. Run all tasks with `uv run poe <task>`.
> Tests run against the installed (non-editable) package in a persistent
> environment per Python version (`.venvs/<version>`); `uv` reinstalls the
> project only when its source changes.
> The setup links agent skills shipped by installed packages into
> `.agents/skills`; rerun `uv run poe setup` after you change dependencies.

### Source code

After the setup, you will probably contribute to the following directories:

- [`src/`](https://github.com/open-nudge/opentemplate/blob/main/src/README.md)
    with the source code of the project
- [`tests/`](https://github.com/open-nudge/opentemplate/blob/main/tests/README.md)
    with the project's tests

Check the [project documentation](https://open-nudge.github.io/opentemplate)
and `code`/`docs` in these folders for more information.

### Make changes

Keep the following in mind:

- __Tests matter__ - use `hypothesis` (or similar) for property-based
    testing if possible.
- __Any changes need 100% test coverage__ - if not possible,
    explain why in the comments or PR description and exclude these lines.
- __Your changes must pass [prek hooks](https://prek.j178.dev/)__.

<!-- vale off -->

> [!NOTE]
> Pre-commit hooks automatically fix your code, therefore you might
> have to recommit multiple times before the commit is accepted.

<!-- vale on -->

### Commit changes

Follow the simplified [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/)
standard in every commit, for example:

```bash
git commit -s -S -m "feat: add new feature"
```

- You can __only use `fix` and `feat` types__ (with `!` for breaking changes);
    __we do not accept any other types__ (such as `chore`, `refactor` or
    `docs`).
- Keep your commits atomic: one logical change per commit.
- __Sign off your commits (use the `-s` flag of `git commit`, as in the
    earlier example).__ See the [DCO](DCO.md) for more information.
- __Sign your commits (use the `-S` flag of `git commit`, as in the
    earlier example).__ See [how to sign commits](https://docs.github.com/en/authentication/managing-commit-signature-verification/signing-commits).
- __Update your branch with `git pull --no-rebase -S --signoff upstream main`__
    (the Update branch button adds no sign-off); on Dependabot pull requests,
    comment `@dependabot rebase`.

<!-- vale off -->

> [!NOTE]
> Signing and commit messages are automatically checked
> by the prek hooks and CI/CD pipeline.

<!-- vale on -->

### Create a pull request

Follow [GitHub Flow](https://guides.github.com/introduction/flow/);
the `main` branch is always in the releasable state.

__Keep pull requests small.__ If you cannot, describe the reasons in the
`pull request` description.

Each pull request must:

- __Have a `type`, as commits do__: only `fix` and `feat`, with `!` for
    breaking changes.
- __Link to the `issue`__ with `Closes #XXX`
    (where `XXX` is the issue number) in the description.
- Target the `main` branch.
- Have a descriptive header and, optionally, a description.
- __For a vulnerability fix__: Name the vulnerability in the header with its
    `CVE` or `GHSA` ID, for example
    `fix: escape user input (CVE-2026-12345)`,
    so the release notes list it under Security fixes.

<!-- vale off -->

> [!TIP]
> Type of the pull request should be the largest
> of all commits (breaking `feat` > breaking `fix` > `feat` > `fix`)

<!-- vale on -->

Other features:

- A workflow labels pull requests by the type in their title (such as
    `feat`) and by the changed files. You can add more labels from the
    repository's label list.
- A workflow marks pull requests without activity for 14 days as
    __stale__ and closes them 28 days later. You can reopen closed pull
    requests.
- The CI/CD pipeline checks every pull request.

> [!WARNING]
> After you submit a PR, __do not rebase it__ (easier to review the changes).

### Merge pull requests

Maintainers merge your pull request __only after the CI/CD checks pass__.
In general, if `prek` checks pass, no major changes are necessary.

<!-- vale off -->

> [!NOTE]
> We use `Squash and Merge` strategy for merging pull requests, individual
> commits should not matter if they follow the guidelines.

<!-- vale on -->

If you need help with this part of the process, tag one of the maintainers
in the PR.

## Code style

`prek` hooks check most of the guidelines, but maintainers
reserve the right to ask for changes in the code style.

In some cases you can ignore a style rule;
if so, describe the reason in a comment.

## Releases

After maintainers merge your PR, the next release includes your changes
automatically.

- __We release new versions of the project after each change__ and follow
    the [Semantic Versioning](https://semver.org/) specification.
- [CHANGELOG](CHANGELOG.md) links to the release notes.
- __We show certain releases to the public__
    by a blog post or a similar announcement
    (see [ANNOUNCEMENTS](ANNOUNCEMENTS.md)).
- Public releases bundle several merged pull requests; maintainers decide
    when to make them.
