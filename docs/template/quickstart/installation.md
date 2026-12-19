<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Installation

## Prerequisites

First, install these tools on your local machine:

1. [Python](https://www.python.org/downloads/) (latest version recommended).
1. [`uv`](https://docs.astral.sh/uv/getting-started/installation/)
    package manager.

> [!NOTE]
> Learn more about `uv` in the [uv documentation](https://docs.astral.sh/uv/)

## Setup

1. Create a new GitHub repository from this template
    (`Use this template` button).
1. Name your repo (__use underscores `_` instead of hyphens `-`__).
1. Add a project description (__required__).
1. __Wait for the setup commit__ (by `github-actions[bot]`; it can take
    minutes).

After that, clone the repository and run `uv run poe setup`
to install dependencies and set up the project.

## Effects

The setup enables these features (and more):

- Ready-to-use project structure
- Set of `20+` labels (see the [OpenTemplate issue labels](https://github.com/open-nudge/opentemplate/labels));
    the `Labeler` workflow adds path and title labels to pull requests
- Predefined templates for issues, pull requests and discussions
- Initial dependency-specific caching enabled in GitHub Actions

## Hardening

The setup workflow also opens two issues:

- `Update repository settings`, with security hardening steps
    (__strongly recommended__)
- `Register for Open Source Security Foundation Best Practices`, with
    manual registration steps for the
    [OpenSSF Best Practices badge](https://www.bestpractices.dev/en)
    (optional, but highly recommended)

### Hardening steps

> [!TIP]
> The `Update repository settings` issue describes these steps in detail.

- Enable third-party bots (if you use any).
- Create a short-lived, repository-scoped, fine-grained personal access token
    and save it as `TEMPLATE_GITHUB_TOKEN`. Grant __Contents: read and write__,
    __Workflows: read and write__, __Administration: read and write__, and
    __Pages: read and write__.
- Prefer a repository secret. An organization-level secret exposes the token to
    more repositories; if you use one, restrict it to the target repository.
- For private repositories __with__ GitHub Secret Protection, enable it in
    __Settings → Advanced Security__ before hardening.
- Run the hardening workflow manually with its workflow dispatch trigger.
- Set up [trusted PyPI publishing](https://docs.pypi.org/trusted-publishers/).
- For private repositories __without__ GitHub Enterprise Cloud,
    set the `NO_GITHUB_ENTERPRISE_CLOUD` configuration variable
    (repository or organization) to any value (for example, `true`).
    The release workflow attests releases by default.
    Public and internal repositories ignore this variable.
- For private repositories __without__ GitHub Code Security
    (formerly part of GitHub Advanced Security),
    set the `NO_GITHUB_CODE_SECURITY` configuration variable
    (repository or organization) to any value (for example, `true`).
    By default, the workflows run CodeQL and upload findings to the Security
    tab. Public and internal repositories ignore this variable (see
    [security](../details/security.md#without-github-code-security)).

> [!WARNING]
> Any non-empty value, even `false`, disables the feature.
> Delete the variable to enable it again.

> [!NOTE]
> Platform limitations prevent full automation.

### Local hardening

> [!WARNING]
> If you ran the `harden` workflow, skip these steps.

The scripts in [`.github/tools/harden`](../../../.github/tools/harden)
apply individual settings locally; `harden.yml` also calls them.

| File                                 | Purpose                                |
| ------------------------------------ | -------------------------------------- |
| `rulesets.sh`                        | Apply the repository rulesets          |
| `pages.sh`                           | Enable Pages through Actions           |
| `pages-tags.sh`                      | Allow Pages deployments from tags      |
| `settings.sh`                        | Configure repository settings          |
| `security.sh`                        | Enable secret scanning features        |
| `codeql.sh`                          | Disable CodeQL default setup           |
| `discussions.sh`                     | Enable discussions                     |
| `immutable-releases.sh`              | Enable immutable releases              |
| `private-vulnerability-reporting.sh` | Enable private reports                 |
| `vulnerability-alerts.sh`            | Enable Dependabot alerts and updates   |
| `pypi.sh`                            | Configure the PyPI release environment |

Install __Bash__, __GitHub CLI__ (`gh`), and __jq__, then authenticate with
`gh auth login` or `GH_TOKEN` with `Administration` `write` permission
(also `Pages` `write` for Pages operations).
Run scripts directly from the checkout root:

```bash
./.github/tools/harden/rulesets.sh 2 .github/rulesets
./.github/tools/harden/settings.sh
./.github/tools/harden/pages.sh
./.github/tools/harden/pages-tags.sh
```

GitHub CLI resolves the target from the current checkout;
set `GH_REPO=owner/repo` to override it.
Pass `0` approvals for solo projects, `1` for two contributors, or `2`
for larger teams (as in the hosted `harden` workflow).

> [!NOTE]
> Each local script changes its own settings and nothing else. The repository
> must have the GitHub features that the script configures.

> [!NOTE]
> Scripts are idempotent. __They keep the current rulesets until
> they create the new ones.__

Configure PyPI approvers locally:

```bash
./.github/tools/harden/pypi.sh 'alice bob' 'release-team'
```

Both arguments accept whitespace-separated values; use `''`
for an empty user or team list. The resolver needs at least two distinct
people, so another person can approve when GitHub prevents self-review.
Each deployment needs approval from one of those people.

GitHub checks reviewer eligibility, repository access, and the six-reviewer
limit when the script updates the environment. In the workflow, these errors
can occur after other hardening steps finish.

Team lookups also need the organization Members read permission
(`read:org` for classic tokens). The script deduplicates users and team members
by ID and resolves approvers before it updates the environment.
With no arguments, it uses `BODY` if nonempty, otherwise `{}`.
Explicit arguments take precedence over `BODY`.

For solo projects or plans without environment reviewers, use the default:

```bash
./.github/tools/harden/pypi.sh
```

### Benefits

- Improved security that follows the
    [OSSF Scorecard checks](https://securityscorecards.dev/#the-checks).
- Enabled GitHub Pages for documentation hosting.
- Applied [GitHub rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets)
    (with [branch protection rules](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/managing-a-branch-protection-rule)).
- Required status checks (from GitHub Actions only) on a branch up to date
    with the default branch before merging.
- Blocked tags that shadow long-running branches (for example, a `main` tag).
- Configured pull request defaults and other repository settings.
- Activated GitHub security features (such as [private vulnerability reporting](https://docs.github.com/en/code-security/security-advisories/guidance-on-reporting-and-writing-information-about-vulnerabilities/privately-reporting-a-security-vulnerability)).

> [!WARNING]
> Exact features depend on repository type,
> but in general: `public` > `enterprise` > `private`.

## Updates

> [!CAUTION]
> This feature does not exist yet.

The template update workflow is a placeholder and does not update
repositories.

## Code sources

- `/.github/workflows/template-setup.yml`
- `/.github/workflows/template-update.yml`
- `/.github/workflows/harden.yml`
- `/.github/tools/harden`
- `/.github/rulesets`
