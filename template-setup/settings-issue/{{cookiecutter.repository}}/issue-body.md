<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

<!-- pyml disable-num-lines 120 line-length,single-title,single-h1 -->

> [!CAUTION]
> Template setup opened this issue because of current GitHub API limitations or for security reasons.
> __A human must review and apply all or some of the settings__ described here.

# Pre-requisites

Enable the following for all repositories:

- __[StepSecurity Actions Security](https://github.com/apps/stepsecurity-actions-security)__ (manages egress rules for GitHub Actions).

> [!NOTE]
> Without the [StepSecurity App](https://github.com/apps/stepsecurity-actions-security), your code still works but is less secure. More details [here](https://github.com/step-security/harden-runner).

# Security hardening

Follow these steps to apply the recommended security settings available in your plan.

## Create a personal access token (PAT)

> [!CAUTION]
> Use the suggested scope and expiration date to reduce exposure.

1. Create a [__GitHub personal access token__](https://github.com/settings/personal-access-tokens/new) with:

- __Token name__: {{cookiecutter.repository}}-one-time-settings

- __Resource owner__: {{cookiecutter.repository_owner}}

- __Expiration date__: Custom ➡️ next day

- __Repository access__: Only select repositories ➡️ Select repositories ➡️ {{cookiecutter.repository_owner}}/{{cookiecutter.repository}}

- __Permissions__: Repository permissions:

  - __Contents__: Read and write (globalize local workflow references and commit the result)
  - __Workflows__: Read and write (update workflow files)
  - __Administration__: Read and write (operations: [`rulesets`](https://docs.github.com/en/rest/repos/rules?apiVersion=2022-11-28#create-a-repository-ruleset), [`gh-pages`](https://docs.github.com/en/rest/pages/pages?apiVersion=2022-11-28#create-a-github-pages-site), [general](https://docs.github.com/en/rest/repos/repos?apiVersion=2022-11-28#update-a-repository), [private vulnerability reporting](https://docs.github.com/en/rest/repos/repos?apiVersion=2022-11-28#enable-private-vulnerability-reporting-for-a-repository), [vulnerability alerts](https://docs.github.com/en/rest/repos/repos?apiVersion=2022-11-28#enable-vulnerability-alerts), [security updates](https://docs.github.com/en/rest/repos/repos?apiVersion=2022-11-28#enable-dependabot-security-updates), [environments](https://docs.github.com/en/rest/deployments/environments?apiVersion=2022-11-28#create-or-update-an-environment), discussions)
  - __Pages__: Read and write (set up `gh-pages`; [permission source](https://docs.github.com/en/rest/pages/pages?apiVersion=2022-11-28#create-a-github-pages-site))

- __Permissions__: Organization permissions (__only__ if you enter __PyPI release teams__):

  - __Members__: Read (resolve teams and [count their members](https://docs.github.com/en/rest/teams/members?apiVersion=2022-11-28#list-team-members))

> [!WARNING]
> Prefer a repository secret. An organization-level secret exposes this token to more repositories; if you use one, restrict its access to this repository.

> Click __Generate token__ and copy it.

1. Add it to repository secrets:

- Open the [secrets page](https://github.com/{{cookiecutter.repository_owner}}/{{cookiecutter.repository}}/settings/secrets/actions/new)
- __Name__: `TEMPLATE_GITHUB_TOKEN` (__exactly this name__).
- __Secret__: Paste the token.

## Run the workflow

Manually run the `Harden` workflow ([click here](https://github.com/{{cookiecutter.repository_owner}}/{{cookiecutter.repository}}/actions/workflows/harden.yml)) and enter:

- __Plan type__: [See GitHub's plans](https://docs.github.com/en/get-started/learning-about-github/githubs-plans) if unsure.
- __Contributors (including you)__: `1` (solo, no approvals), `2` (the other person approves each pull request), `3 (or more)` (two people other than the author approve each pull request, most secure). Read more [here](https://github.com/ossf/scorecard/blob/main/docs/checks.md#branch-protection).
- __PyPI release reviewers__: GitHub users who approve PyPI releases, for example `alice, bob`.
- __PyPI release teams__: slugs of organization teams that approve PyPI releases, for example `core` (teams need access to this repository).

> [!IMPORTANT]
> With `2` or more contributors in public or Enterprise repositories, set release reviewers, teams, or both. Use at most 6 entries (users and teams combined) that cover at least 2 distinct people. This way, whoever publishes a release can never approve it, while someone else always can.

## Cleanup

Remove `TEMPLATE_GITHUB_TOKEN` from [repository secrets](https://github.com/{{cookiecutter.repository_owner}}/{{cookiecutter.repository}}/settings/secrets/actions).

# PyPI deployment

> [!CAUTION]
> __Skip if you want a private project.__ You can enable this later.

To deploy a Python package to PyPI:

Go to [PyPI Publishing](https://pypi.org/manage/account/publishing/), scroll to "Add a new pending publisher" and enter:

- __PyPI Project Name__: {{ cookiecutter.repository }}
- __Owner__: {{ cookiecutter.repository_owner }}
- __Repository name__: {{ cookiecutter.repository }}
- __Workflow name__: release.yml
- __Environment name__: pypi

> [!IMPORTANT]
> The `Harden` workflow creates the `pypi` environment. With `2` or more contributors, publishing requires approval from one of the __PyPI release reviewers__ other than the release publisher.
> The `harden` workflow checks the approvers only when you run it. If they later drop to one person, add approvers or disable __Prevent self-review__ in [environment settings](https://github.com/{{cookiecutter.repository_owner}}/{{cookiecutter.repository}}/settings/environments).

GitHub Actions will now deploy to PyPI on new releases (pushed signed tags).

> [!TIP]
> Release to PyPI after the setup. The versioning scheme makes the first release `0.0.1`, which you can iterate on later (`0.1.0` marks the first usable release).

{% if not cookiecutter.has_dependency_graph %}

# Dependency graph

[Enable the dependency graph manually](https://github.com/{{cookiecutter.repository_owner}}/{{cookiecutter.repository}}/settings/security_analysis). __Without it, the GitHub Software Bill of Materials (SBOM) does not appear in `Releases`__.

{% endif %}

# Malware alerts

[Enable Dependabot malware alerts manually](https://github.com/{{cookiecutter.repository_owner}}/{{cookiecutter.repository}}/settings/security_analysis) (__Dependabot → Malware alerts__), the GitHub API cannot enable them. Dependabot then alerts when a dependency matches a malicious package advisory.

# Organization setup

> [!TIP]
> Refer to [this guide](https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/creating-a-default-community-health-file) for community health files (such as `funding.yml`).

# More resources

- [Open Source Guide](https://opensource.guide/)
- [Open Source Security Foundation Guides](https://openssf.org/resources/guides/)
