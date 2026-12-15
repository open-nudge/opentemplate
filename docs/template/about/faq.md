<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# FAQ

## Why does the template use [`pyrefly`](https://github.com/facebook/pyrefly)?

The template uses `pyrefly` for type checking because it:

- makes the package `pip` installable
- supports local configuration from `pyproject.toml`
- emits JSON output consumed by [`mutmut`](https://mutmut.readthedocs.io/en/latest/)
    for type-aware mutation filtering

## Where does `uv` install the dependencies?

In the `.venv` virtual environment inside the project directory,
so everything stays local to the project.
Tests run in separate environments per Python version (`.venvs/<version>`),
which install the package non-editable, as users would.

## Why is `CHANGELOG.md` empty?

It links to GitHub releases, which serve as the changelog.

Options considered:

- __Manual updates__ – Often fall out of date.
- __Bot updates__ – Conflicts with branch protection ([details](https://github.com/orgs/community/discussions/25305)).
- __GitHub releases link__ – Automated and secure.

> [!TIP]
> You can manually copy release notes into `CHANGELOG.md`
> after a release.

## Why are there so many caches in GitHub Actions?

The workflows keep a cache for each `dev-dependency`, for the standard
dependencies (optional ones included) and even for their combinations.

This cuts download times, so the workflows run faster.

> [!TIP]
> Check `.github/workflows/cache.yml` for cache settings.
