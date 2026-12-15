<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Compare `opentemplate` to similar tools

This guide compares [`open-nudge/opentemplate`](https://github.com/open-nudge/opentemplate)
with similar templates, libraries, and platforms.
This overview reflects our opinion, so check the details yourself.

> [!NOTE]
> If you spot inaccuracies, open an issue or pull request with corrections.

## Feature comparison

The following table compares `opentemplate` to similar tools:

<!-- pyml disable-num-lines 15 line-length-->

| Feature                 | [`open-nudge/opentemplate`](https://github.com/open-nudge/opentemplate) | [`pyscaffold`](https://github.com/pyscaffold/pyscaffold) | [cookiecutter-hypermodern-python](https://github.com/cjolowicz/cookiecutter-hypermodern-python) | [`microsoft/python-package-template`](https://github.com/microsoft/python-package-template) |
| ----------------------- | ----------------------------------------------------------------------- | -------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| **Type**                | Template                                                                | Library                                                  | Template                                                                                        | Template                                                                                    |
| **Open Source**         | ✅                                                                      | ✅                                                       | ✅                                                                                              | ✅                                                                                          |
| **Free**                | ✅                                                                      | ✅                                                       | ✅                                                                                              | ✅                                                                                          |
| **Actively Maintained** | ✅                                                                      | ❌                                                       | ❌                                                                                              | ❌                                                                                          |
| **Security-Focused**    | ✅                                                                      | ❌                                                       | ❌                                                                                              | ❌                                                                                          |
| **Latest Tools**        | ✅                                                                      | ❌                                                       | ❌                                                                                              | ❌                                                                                          |
| **Mature**              | ❌                                                                      | ✅                                                       | ❌                                                                                              | ✅                                                                                          |
| **Unified Config**      | ✅                                                                      | ❌                                                       | ❌                                                                                              | ❌                                                                                          |
| **GitHub-Centric**      | ✅                                                                      | ❌                                                       | ❌                                                                                              | ❌                                                                                          |

### Key notes

- **Free**: No extra cost for advanced features, but GitHub pricing can apply.
- **Latest Tools**: Uses best-in-class tools
    (such as [`ruff`](https://github.com/astral-sh/ruff) for linting).
- **Unified Config**: One `pyproject.toml` configures both local and CI/CD
    setup.

## How `opentemplate` stands out

Compared to tools such as [snyk](https://snyk.io/), `opentemplate` is:

- **DevSecOps-Inspired** – Security-aware but not solely focused on security.
- **Python-Centric** – Designed specifically for Python projects.
- **Truly Open Source** – Unlike freemium or paid tools.
- **GitHub-Integrated** – Built for GitHub, not as a standalone platform.

If you want a modern, security-focused, and GitHub-native Python template,
`opentemplate` is a compelling choice.
