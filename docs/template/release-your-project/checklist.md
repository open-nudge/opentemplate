<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Release checklist

> [!NOTE]
> Automation handles most of the release process,
> but you update some details of your project by hand.

## [README](../../index.md)

1. Update the __`Features`__ section with ~5 key points.

1. Keep __`Usage`__ clear and concise.

1. Add `__Examples__`:

    1. Basic usage

    1. Common task

    1. Advanced and expert-level usage

> [!CAUTION]
> Review the [README](../../index.md) after changes to keep it coherent.

## Project metadata

- `[project].classifiers` – Add relevant
    [PyPI classifiers](https://pypi.org/classifiers/).
- `[project].keywords` – Confirm package keywords.
- `[project].dependencies` and `[project].optional-dependencies` –
    Double-check runtime dependencies and version constraints.
- `[project].scripts`, `[project].gui-scripts`, and
    `[project].entry-points` – Confirm command and entry-point metadata.
- For dependencies, review `uv.lock` (upgraded by `prek` on every commit).

> [!TIP]
> For public projects after the first release, remove the repository
> and documentation entries of `exclude` in `lychee.toml` to check all links.

## Documentation

> [!CAUTION]
> Adjust the `/docs` structure and content to your project.

Consult the [documentation guide](../details/documentation.md)
for more details.

> [!NOTE]
> [`mkdocs-awesome-pages`](https://github.com/lukasgeiter/mkdocs-awesome-pages-plugin)
> adds any content in folders such as `/docs/tutorials` to the documentation.

> [!CAUTION]
> Check `mkdocs.yml` and the generated docs by hand.

## Security

- Check and update `CODEOWNERS`
    ([docs](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners)).
- Complete `TBD` sections in `SECURITY-SELF-ASSESSMENT.md`
    ([guide by the Cloud Native Computing Foundation](https://tag-security.cncf.io/community/assessments/guide/self-assessment/#non-goals)).
- __Optional:__ Add more contact details to [`SECURITY.md`](../../SECURITY.md).

## Documents

- Make sure `ROADMAP.md` outlines plans for the next release (if you keep it).
- __Optional:__ Add more governance details to [`GOVERNANCE.md`](../../GOVERNANCE.md).
