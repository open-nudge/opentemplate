<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Advanced

To host your own template based on `opentemplate`:

1. [Fork the repository](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/fork-a-repo)
    to your own GitHub account or organization
1. Make it a [template repository](https://docs.github.com/en/repositories/creating-and-managing-repositories/creating-a-template-repository)
1. Follow the steps in the [quick start guide](../quickstart/usage.md)
    (for example, hardening)
1. Clone the repository, run `uv run poe setup`, and make your changes

> [!TIP]
> Improvements to `opentemplate` are welcome. Open an issue and discuss it
> with the maintainers; they can merge your features upstream.

## General

As __`opentemplate` is also a Python package__, its own checks test
many adjustments as you develop them.

Caveats to remember:

- `.github/workflows/*template-*` - key files, as they handle
    `template` related functionality, such as testing
- `.github/workflows/*release*.yml` - the most complex workflow;
    __tests do not fully cover some parts__.

## Tips

When you add a new feature (such as a tool or a check), consider these
steps:

1. Check if the tool is available as a Python package
    (for example, on [`PyPI`](https://pypi.org/))

1. __If yes and it fits in one of the categories (such as `dev-python`)__:

    1. Add the package to `pyproject.toml`
        (usually `dev-<category>` in the `[dependency-groups]` section)

    1. Specify the major version alone (such as `>=1`) for `1.0.0` and later,
        or the exact version for earlier versions

    1. Add the tool call to `[tool.poe.tasks]` under `check-<category>`
        and, for tools that fix issues, `fix-<category>`

1. __If yes, but no fitting category exists__:

    1. Create a new `dev-<category>` and put the package there

    1. Create an entry in `prek.toml`
        under the `repo = "local"` entry, with `id = "<category>"`

    1. Create these workflows in `.github/workflows`
        (see the [GitHub Actions guide](../details/github-actions.md)):

        1. `<category>.yml` - checker run on human PRs

        1. `_<category>.yml` - checker run used by the caller,
            probably built on
            `.github/workflows/_run-check.yml`

1. __If not__:

    1. Create an entry in `prek.toml`
        __if the tool is available as a `prek` hook__
        (or try to create one if not)

    1. Create these workflows in `.github/workflows`
        (see the [GitHub Actions guide](../details/github-actions.md)):

        1. `<category>.yml` - checker run on human PRs

        1. `<category>-update.yml` - if the tool needs scheduled updates

1. Run the new check with `uv run prek run <id> --all-files`
    (`<id>` from `prek.toml`)

1. Open a pull request to run the new workflows

> [!TIP]
> The order of `prek.toml` entries matters.
> Think about how the changes your entry makes affect the whole pipeline.

> [!CAUTION]
> This is a rough guide; often you will have to check specific features
> and their implementation (start with the
> [details documentation](../details/index.md)).
