<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# GitHub Actions

CI/CD pipelines run on
[GitHub Actions](https://github.com/features/actions).

> [!IMPORTANT]
> No pipeline modifies the repository contents (for example, none runs a
> formatter); pipelines check the compliance of source code instead
> (for example, by linting).

## Pipelines

> [!NOTE]
> The `.github` directory holds the configuration, in particular
> `.github/workflows`

Pipelines run about the same steps as `prek` hooks. Other documents describe
the tools in detail, for example
[legal](/docs/template/details/legal.md),
[python](/docs/template/details/python.md),
[other languages](/docs/template/details/other-languages.md)
and [prose](/docs/template/details/prose.md).

Features of note include:

- each workflow starts with a semantic prefix that defines its purpose
    (such as `tests`, `security` or `docs`)

- most workflows in each semantic group come in two flavors:

    - `<type>.yml` - the check (linter) of `type`, run on every push to
        the pull request. It usually runs __only if the pull request changes
        files of interest__, for example `**.md` files for `markdown.yml`
    - `_<type>.yml` - de facto implementation of the linter,
        called by `<type>.yml`

- reusable (helper) workflow names start with a single underscore
    (`_<name>.yml`), such as `_<type>.yml` or `_run-check.yml`

- `*-update.yml` workflows run periodically, see
    [scheduled jobs documentation](/docs/template/details/scheduled-jobs.md)
    for more details

> [!NOTE]
> Some workflows do not follow this structure: some checks
> do not run on every push, so only `<type>.yml` is present.

## Reusable workflows

[Reusable workflows](https://docs.github.com/en/actions/sharing-automations/reusing-workflows):

- Improve security (as the source code is not modifiable
    by the repository owner)
- Keep workflow implementations centralized in the OpenTemplate repository.
    In generated repositories, `harden.yml` pins reusable workflow references
    to the commit SHA of the latest `opentemplate` release.

Switch to local workflows instead of reusable ones if you:

- want to fully control your pipelines
- want to host or adjust the pipeline yourself
- do not want the pipelines to change behavior without your consent

If so, check the [configuration](#configuration) section.

## Notable workflows

These workflows are worth a closer look:

- `release-test.yml` - runs the release (`_release.yml`) on PRs,
    but does not attest or publish anything
- `_run-check.yml` - runs __most of the checks__
    defined in `_<type>.yml` as a sort of centralized runner
- `security-*` - run on PRs and periodically to check the security
    of the project, see [security](/docs/template/details/security.md)
    section for more details

## Caching

All workflows use a centralized cache (created from the `main` branch).
After a PR merge, `cache.yml` updates (if needed) and stores the cache.

Only `cache.yml` (and `template-setup.yml` for the initial commit)
can write to the cache. `release.yml` does not use it at all
(`cache-mode: "none"`), and all other workflows use
[`cache-mode: "read"`](https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching#controlling-cache-access-with-cache-mode).

> [!NOTE]
> Each workflow caches the minimal set of dependencies it needs.

> [!TIP]
> For the source code, check `cache.yml`

## Configuration

> [!IMPORTANT]
> You __can__ control many of the features in `pyproject.toml`, as the
> [configuration](#configuration) section describes.

### Change workflow reusability

Scripts in `.github/reusability`:

- `localize.sh` - changes pinned reusable workflow references
    (that point to `open-nudge/opentemplate`) to local workflows
- `globalize.sh` - changes local workflows to reusable workflow references
    pinned to a commit SHA (by default, of the latest release)

Run `.github/reusability/localize.sh` or
`.github/reusability/globalize.sh [directory] [skip_files] [repository] [commit_sha]`
to apply the changes. If you omit the SHA, the globalize script resolves the
commit of the latest release.

> [!CAUTION]
> `localize.sh` is safe to run, but use `globalize.sh` with caution.
> It can incorrectly `globalize` local workflows or actions you added on
> top of the template.

## Code sources

- `pyproject.toml`
- `.github/workflows/*.yml`
- `.github/actions/*/action.yml`
