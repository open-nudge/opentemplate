<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Environment dependencies policy

## Purpose

This policy describes how `opentemplate` maintainers
consume third-party packages.

## Scope

This policy applies to all `opentemplate` maintainers
and all third-party packages used in the `opentemplate`
project.

## Policy

`opentemplate` contributors must follow these guidelines
when they use third-party packages:

### General

- Do not use third-party packages that `opentemplate` does not need.
- Use maintained third-party packages with a reasonably good reputation.
- Prefer small, single-purpose packages over large, complex ones.
- Write small features in the project rather than pull in a third-party
    package (unless the package is lightweight, well-maintained and has a
    good reputation).
- Avoid third-party packages with known security vulnerabilities.
- Before you send changes with new dependencies, make sure all automated
    tests pass (`prek` checks and continuous integration pipelines).

### Versioning

- Use a package manager to manage third-party dependencies.
- Lock __all dependencies__ (developer tools too) before you merge
    the changes.
- Specify __only__ `major` versions for all stable third-party packages
    (version `1.x.y` or later) unless compatibility or functionality
    needs `minor` or `patch` versions.
- Specify `major`, `minor`, and `patch` versions for all pre-release
    third-party packages (version `0.x.y`).
- Use the latest `major` version of all third-party packages whenever possible.
- Tools outside the lock file follow the same 7-day cooldown
    (GitHub Actions pinned to commit SHAs by Dependabot, the newest Trivy
    release at least 7 days old). Components of GitHub-hosted runners
    (such as the `actions/setup-python` interpreter, `git` or `gh`) follow
    the runner image updates. `cog` sets the Python minor version and
    `uv.lock` the `uv` version.

## Procedure

To add a new third-party package to `opentemplate`,
contributors must follow these steps:

1. Is the package necessary for the functionality
    of `opentemplate`?
1. How stable is the package? Is it a pre-release version (`0.x.y`) or a stable
    version (`1.x.y` or later)?
1. Research the package. Is it well-maintained? Does it have a good reputation?
1. Choose a compatible version of the package.
    Use the latest version whenever possible.
1. Update `[project].dependencies` in `pyproject.toml`.
1. Run `uv lock` to lock the dependencies.

## Vulnerabilities

`uv.lock` is the single source of dependency versions. Only Dependabot
updates it (apart from `pyproject.toml` changes):

- version updates wait 7 days after a release (`cooldown`),
    so they skip freshly published (possibly malicious) releases
- security updates fix vulnerable packages without the cooldown,
    as soon as the advisory comes out

`uv audit` (`prek` and CI) fails on known vulnerabilities.
Resolve them as follows:

<!-- pyml disable-num-lines 7 line-length-->

| Situation                        | Action                                                                |
| -------------------------------- | --------------------------------------------------------------------- |
| Fix released                     | Merge the Dependabot security update (or `uv lock --upgrade-package`) |
| Fix capped by a dependency       | Bump or replace the dependency                                        |
| No fix released                  | `ignore-until-fixed` in `[tool.uv.audit]` with a reason               |
| Not applicable to `opentemplate` | `ignore` in `[tool.uv.audit]` with a reason                           |

## Archived or deprecated packages

When a third-party package reaches end of life, the `opentemplate`
maintainers must replace it with a suitable alternative.

## Enforcement

The `opentemplate` maintainers enforce this policy: they review each
other's code changes to make sure the changes follow it.

## Exceptions

The `opentemplate` maintainers and leaders can grant exceptions
to this policy on a case-by-case basis.

## Credits

The maintainers adapted this policy from the
[Kubescape Community](https://github.com/kubescape/kubescape/blob/master/docs/environment-dependencies-policy.md)
and
[Project Capsule](https://github.com/projectcapsule/capsule/blob/main/DEPENDENCY.md)
