<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Basic

This guide covers essential adjustments to the template.

> [!CAUTION]
> Keep changes minimal to simplify updates.
> If your changes relate to a specific section,
> consult [details documentation](../details/index.md).

## Project metadata

Declare package metadata directly in the `[project]` table of
`pyproject.toml`.

- __Runtime Dependencies__ – Add dependencies to `[project].dependencies`;
    uv resolves them into `uv.lock`.
- __Keywords__ – Edit `[project].keywords`.
- __Classifiers__ – Edit `[project].classifiers`.
- __Nested Metadata__ – Configure optional dependencies, scripts,
    GUI scripts, and entry points in their `[project]` fields.

## Tool configuration

Make development and tool adjustments in `pyproject.toml`, which controls:

- __Developer Dependencies__ – Managed in `[dependency-groups]`
    (each dependency prefixed by `dev`).
- __Tool Settings__ – Configures tools such as
    [`ruff`](https://docs.astral.sh/ruff/configuration/)
    in the `[tool.<name-of-tool>]` section.
- __Developer Commands__ – Defined under `[tool.poe.tasks]`
    (such as `check-<type>` or `fix-<type>`).

> [!NOTE]
> The file orders tool sections by importance and expected frequency of change.

## `prek`

Edit `prek.toml` to configure tools that do not integrate with
`pyproject.toml`.

> [!TIP]
> Non-`pyproject.toml` configurations are at the beginning of the file.

More details: [prek documentation](https://prek.j178.dev/configuration/)

## GitHub Actions

`opentemplate` minimizes manual GitHub Actions configuration,
so you can make changes through `pyproject.toml`.

To add or change actions, edit the files in the `.github/workflows/` folder.

> [!TIP]
> See [GitHub Actions Guide](../details/github-actions.md) for more information.

## Other adjustments

For other changes, check:

- Relevant documentation sections (start with the
    [details documentation](../details/index.md)).
- [FAQ](../about/faq.md) for general questions.
- [Tips and Tricks](../about/tips-and-tricks.md)

> [!IMPORTANT]
> __Need Help?__ Search the docs for specific files or directories.
> If you cannot find what you need,
> [open an issue](https://github.com/open-nudge/opentemplate/issues).

## Code sources

- `pyproject.toml`
- `prek.toml`
- `.github/workflows/`
