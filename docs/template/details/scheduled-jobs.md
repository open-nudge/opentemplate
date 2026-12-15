<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Scheduled jobs

`opentemplate` runs scheduled jobs weekly, typically on weekends.

> [!TIP]
> All cron-like jobs are in `/.github/workflows` and use the
> `on: schedule` trigger.

## Jobs

Most scheduled jobs focus on security (`security-*` workflows)
and run periodically, as vulnerabilities evolve:

- __Security posture analysis:__ [`ossf/scorecard`](https://github.com/ossf/scorecard)
- __Vulnerability scanning:__ [`uv audit`](https://docs.astral.sh/uv/)
    and [Trivy](https://github.com/aquasecurity/trivy), which scans the Python
    Software Bill of Materials (SBOM)
- __License compliance:__ Trivy (distributed Python dependencies)
- __Bug detection and code quality:__ [`semgrep/semgrep`](https://github.com/semgrep/semgrep)
- __Malicious dependencies detection:__ [`DataDog/guarddog`](https://github.com/DataDog/guarddog)
- __GitHub Actions analysis:__ [CodeQL](https://codeql.github.com/)
    and [`zizmor`](https://github.com/zizmorcore/zizmor)

> [!NOTE]
> These also run after every merge to `main`, so the GitHub Security tab
> (and the baseline that GitHub compares pull request alerts against) stays
> current. SBOM scans (`security-sbom-python-update.yml`) run on schedule,
> not after merges.

Weekly `uv audit`, `semgrep`, `guarddog`, CodeQL and `zizmor` scans
run from a single workflow (`security-sarifs-update.yml`), against both
`main` and the latest release (the code users install), as `main` can
contain unreleased commits. The same applies to Python SBOM scans
(`security-sbom-python-update.yml`).

## Cache

`cache.yml` rebuilds dependency caches after every merge to `main` and
weekly, so GitHub does not evict them after 7 days without use.

## prek (formerly pre-commit)

Independent `prek` hooks update weekly. All hooks run against the
latest `main` branch state to check that updates are correct.

## Content generation

[`cog`](https://github.com/nedbat/cog) automates content generation based on
source code comments (`DO NOT EDIT UNTIL end marker` in `pyproject.toml`).

[`open-nudge/cogeol`](https://github.com/open-nudge/cogeol) integrates
[Python's end-of-life](https://endoflife.date/) data to simplify management.

Together with GitHub Actions, these tools:

- Support the latest three Python versions.
- Keep CI/CD on the supported Python versions.
- Open PRs for new releases and scheduled deprecations.

## Template updates

> [!NOTE]
> Nothing automates template updates __yet__; the workflow is a
> placeholder for future use.

## Code sources

- `.github/workflows/*prek*.yml`
- `.github/workflows/*security-uv-audit*.yml`
- `.github/workflows/*security-semgrep*.yml`
- `.github/workflows/*security-guarddog*.yml`
- `.github/workflows/*security-codeql*.yml`
- `.github/workflows/*security-zizmor*.yml`
- `.github/workflows/*security-sarifs*.yml`
- `.github/workflows/security-sbom-python-update.yml`
- `.github/workflows/security-scorecard-update.yml`
- `.github/workflows/cache.yml`
- `.github/workflows/*generation*.yml`
