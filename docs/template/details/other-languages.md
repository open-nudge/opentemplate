<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Other languages

> [!IMPORTANT]
> These checks cover other languages, but most tools are Python-based, and
> `pyproject.toml` holds the configuration.

Besides Python, both `prek` and CI check these markup and configuration
languages:

- Generic text checks -
    [`codespell`](https://github.com/codespell-project/codespell) checks
    spelling, and
    [`editorconfig-checker`](https://github.com/editorconfig-checker/editorconfig-checker)
    checks compliance with [`editorconfig`](https://editorconfig.org/).
    `opentemplate` also looks for merge conflict strings and checks that
    executable scripts start with a shebang (`#!`)
- `yaml` - [`adrienverge/yamllint`](https://github.com/adrienverge/yamllint)
    checks GitHub Actions workflows, `mkdocs.yml`, and `prek.toml`
- `pyproject.toml` -
    [`abravalheri/validate-pyproject`](https://github.com/abravalheri/validate-pyproject)
    checks the Python project configuration
- `json` - [`prek` built-in hooks](https://prek.j178.dev/built-in-hooks/)
    check JSON configuration files
- `toml` - basic syntax checks
- `ini` - [`danieljrmay/pyinilint`](https://gitlab.com/danieljrmay/pyinilint)
    checks `.editorconfig` and `.vale.ini`
- `markdown` - all `markdown` files (see [prose](prose.md) for details)
- `CITATION.cff` -
    [`citation-file-format/cffconvert`](https://github.com/citation-file-format/cffconvert)
    checks the citation file

As with other commands, each language has a `check-<language>` and (if
available) a `fix-<language>` variant, and follows the standard procedure in
the [configuration section](../configuration/index.md).

## Code sources

- `pyproject.toml`
- `prek.toml`
- `.github/workflows/<language>*.yml`
