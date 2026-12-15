<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Prose

This document covers non-code aspects of `opentemplate`,
such as prose checks, documentation, and related files.

## Checks and fixes

### Markdown

Markdown is the primary format for project documentation.
These tools format and check it:

- __Formatting:__ [`mdformat`](https://github.com/hukkin/mdformat)
- __Linting:__ [`pymarkdownlnt`](https://github.com/jackdewinter/pymarkdown)
    (similar to [`markdownlint`](https://github.com/DavidAnson/markdownlint))
- __Dead link checking:__ [`lychee`](https://github.com/lycheeverse/lychee)
    (runs in `prek`, not in GitHub Actions, as hosts often block CI runners;
    configured in `lychee.toml`)

### `vale`

[`vale`](https://github.com/errata-ai/vale) checks writing style and grammar.
`prek` and GitHub Actions run it on any text files
(__it needs internet access__).
It also runs the [`vale-llm-slop`](https://github.com/Syntaf/vale-llm-slop)
styles. `Slop` flags phrases typical of LLM-written text.
`STE` applies Simplified Technical English (ASD-STE100) rules to Markdown
(for example, `must` and `can` instead of `should` and `may`).

> [!TIP]
> To exclude specific checks, update `.vale.ini` instead of `pyproject.toml`.
> See [Vale's documentation](https://vale.sh/docs/vale-ini) for details.

> [!CAUTION]
> Many findings of type `suggestion` and `warning`
> __will be false positives__. Use your judgment when you address them.

## Documentation files

- __`ROADMAP.md`__ – Planned features and changes.
    __Update before each release or remove.__
- __`ADOPTERS.md`__ – List of project adopters, categorized.
- __`ANNOUNCEMENTS.md`__ – Updates on releases, discussions, and other project news.
- __`CONTRIBUTING.md`__ – How to contribute.
- __`SUPPORT.md`__ – Support channels and Code of Conduct information.

## Code sources

- `pyproject.toml`
- `prek.toml`
- `.github/workflows/prose.yml`
