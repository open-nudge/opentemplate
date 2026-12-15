<!--
SPDX-FileCopyrightText: © 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Pyproject's [project] metadata source

## General rules

- Each file in this directory represents one metadata field
    (for example, `dependencies.txt` -> `project.dependencies` in `pyproject.toml`).
- Each folder represents a nested metadata section
    (for example, `optional-dependencies/agents.txt` ->
    `project.optional-dependencies.agents` in `pyproject.toml`).
- Put each value on a new line (for example, `keywords.txt` can contain
    `library\npython\n`).
- Comments begin with `#` and have no effect.

## More resources

- See each file or folder for specific metadata details.
- See the
    [Python packaging guide](https://packaging.python.org/en/latest/guides/writing-pyproject-toml/)
    for a list of available fields and their meaning.
