<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Security

This document outlines security practices in the template.

> [!NOTE]
> See [installation and hardening](../quickstart/installation.md)
> for more security measures.

## Checks

Key security checks include:

- __Commit validation:__ Enforced signature and Developer Certificate of
    Origin (DCO) sign-off
    ([`siderolabs/conform`](https://github.com/siderolabs/conform))

- __Branch protection:__ No direct commits to `main` enforced locally by
    [`prek` built-in `no-commit-to-branch` hook](https://prek.j178.dev/built-in-hooks/)

- __Vulnerability scanning:__ [`uv audit`](https://docs.astral.sh/uv/)
    (all locked dependencies)

- __Malicious dependencies detection:__ [`DataDog/guarddog`](https://github.com/DataDog/guarddog)
    (runtime Python dependencies and GitHub Actions, CI only)

- __Secret scanning:__ [`trufflesecurity/trufflehog`](https://github.com/trufflesecurity/trufflehog)

- __Language-specific security checks:__

    - [`zizmor`](https://github.com/woodruffw/zizmor) for GitHub Actions security
    - [CodeQL](https://codeql.github.com/) for GitHub Actions security (CI only)
    - [`semgrep/semgrep`](https://github.com/semgrep/semgrep) for Python and more

- __Pinned dependencies:__ [OpenSSF Scorecard](https://github.com/ossf/scorecard/blob/main/docs/checks.md#pinned-dependencies)

> [!IMPORTANT]
> These checks run both locally (`prek`) and in CI/CD.

> [!TIP]
> Most configuration is in `pyproject.toml` and `prek.toml`,
> the rest in `.github/workflows`.

## GitHub Actions

> [!IMPORTANT]
> See [GitHub Actions section](github-actions.md) for details.

Security measures:

- __Minimal permissions__ for GitHub Actions
- __Software Bill of Materials (SBOMs):__ Generated, stored, and attested in releases
- __Signed release tags:__ restricted to repository admins, and
    `release.yml` releases only tags whose signature GitHub verifies
    ([details](../release-your-project/process.md#tags))
- __Reusable workflows__ for key tasks (such as `release` and `test`) to reduce
    misconfiguration risks
    ([more info](https://github.blog/security/supply-chain-security/slsa-3-compliance-with-github-actions/))
- __Egress monitoring:__ [`stepsecurity/harden-runner`](https://github.com/step-security/harden-runner)
- __Static analysis:__ [`actionlint`](https://github.com/rhysd/actionlint)

> [!IMPORTANT]
> Security checks (such as `scorecard`) run __weekly__.

### SLSA

[Supply-chain Levels for Software Artifacts (SLSA)](https://slsa.dev/spec/v1.2/)
status of the released distributions:

- __Build track__: [L3](https://slsa.dev/spec/v1.2/build-requirements)
    (L2 for `open-nudge/opentemplate` itself, as it relies on its own build).
    Reusable workflows that run no project code build the distributions
    and attest their provenance (PyPI also receives the provenance).
    `_release-vsa.yml` verifies the provenance and attests the result as a
    [Verification Summary Attestation](https://slsa.dev/spec/v1.2/verification_summary)
    (VSA), bundled with the distributions in the release
    (see [release process](../release-your-project/process.md#verifications)).

## Security documents

> [!TIP]
> Review these documents and adapt them to your project.

The [Open Source Security Foundation](https://www.bestpractices.dev/en)
recommends these documents:

- __Security policy:__ [`SECURITY.md`](https://github.com/ossf/scorecard/blob/main/docs/checks.md#security-policy)
- __Machine-readable security insights:__ [`SECURITY-INSIGHTS.yml`](https://github.com/ossf/security-insights-spec)
- __Third-party dependency policy:__ [`SECURITY-DEPENDENCY.md`](../../SECURITY-DEPENDENCY.md)
- __Self-assessment report:__ [`SECURITY-SELF-ASSESSMENT.md`](../../SECURITY-SELF-ASSESSMENT.md)
    per [Cloud Native Computing Foundation (CNCF) guidelines](https://tag-security.cncf.io/community/assessments/guide/self-assessment/#non-goals)
- __Changelog:__ [`CHANGELOG.md`](../../CHANGELOG.md) with links to
    GitHub releases ([FAQ](../about/faq.md))
- __Answers for the OpenSSF Best Practices badge:__
    [`.bestpractices.json`](https://github.com/coreinfrastructure/best-practices-badge/blob/main/docs/bestpractices-json.md)
    pre-fills the [badge](https://www.bestpractices.dev/en) criteria
    that the template meets; register once, by hand, from the
    `Register for Open Source Security Foundation Best Practices` issue

> [!IMPORTANT]
> See the full [OpenSSF Scorecard checklist](https://github.com/ossf/scorecard/blob/main/docs/checks.md).

## Adjustments

Most security configurations (such as `check-security` and `check-workflow`)
are in `pyproject.toml`.
Security workflows are in `.github/workflows` (prefix: `security-`,
or `_security-` for reusable workflows).

### Security tab categories

Scanners do not upload results themselves (pull requests run without write
permissions). `.github/workflows/_security-upload.yml` uploads their
Static Analysis Results Interchange Format (SARIF) files on `main`
(push and weekly) and during releases.
It uploads one analysis per tool, with the category
`/tool:<tool>/scope:<scope>/language:<language>`:

<!-- pyml disable-num-lines 13 line-length-->

| Tool      | Category                                                   |
| --------- | ---------------------------------------------------------- |
| CodeQL    | `/tool:codeql/scope:workflows/language:actions`            |
| zizmor    | `/tool:zizmor/scope:workflows/language:actions`            |
| Semgrep   | `/tool:semgrep/scope:repository/language:all`              |
| uv audit  | `/tool:uv-audit/scope:dependencies/language:python`        |
| GuardDog  | `/tool:guarddog/scope:dependencies-<tier>/language:python` |
| GuardDog  | `/tool:guarddog/scope:actions/language:actions`            |
| Trivy     | `/tool:trivy/scope:sbom-<name>/language:python`            |
| Trivy     | `/tool:trivy/scope:licenses-<name>/language:python`        |
| Scorecard | `/tool:scorecard/scope:repository/language:all`            |

> [!NOTE]
> New uploads do not replace analyses under other categories (for example,
> from earlier template versions). Delete them under
> __Security → Code scanning → Tool status__ to close their alerts.

GitHub keeps analyses per ref and category:

- `main` (push and weekly) replaces the last `main` analysis,
    so the Security tab reflects the latest commit, not the latest release
- releases upload against the tag (separate from `main`); they also attest
    the SARIF files of the released commit and attach them to the
    GitHub release
- pull requests upload nothing and list findings in the job summary

### uv audit

`uv audit` checks `uv.lock` (all groups) against the
[Open Source Vulnerabilities (OSV) database](https://osv.dev/)
on every commit (`prek`) and in CI.
Fixes arrive as Dependabot security updates, which (unlike version updates)
skip the 7-day cooldown,
see [`SECURITY-DEPENDENCY.md`](../../SECURITY-DEPENDENCY.md#vulnerabilities).
To ignore specific vulnerabilities, add their IDs (any alias)
with a reason to `[tool.uv.audit]` in `pyproject.toml`:

- `ignore` - not applicable to the project
- `ignore-until-fixed` - no fix released yet, reported again when fixed

### Trivy

[Trivy](https://github.com/aquasecurity/trivy) scans the Python SBOMs
(per tier, Python version and operating system) for known vulnerabilities
and licenses. The SBOMs cover the distributed environments: `extras`
(a superset of `core`) and, on releases, also `core` separately.
It runs on every pull request (results in the job summary),
weekly (`main` and the latest release)
and before every release (`.github/workflows/_sbom.yml`).
Results of the weekly and release scans go to the Security tab.
You triage vulnerabilities in the Security tab, while disallowed licenses
fail the job (see [legal](legal.md#license-compliance)).

`.trivy.yaml` holds the configuration (allowed licenses) and
`.trivyignore.yaml` lists the triaged findings to ignore.
__Every scan needs both files__. Releases attest and attach them
(`trivy-config-<commit SHA>.yaml`, `trivy-ignore-<commit SHA>.yaml`),
so anyone can audit what the released scans ignore.

Every run installs the newest Trivy release published (and last edited)
__at least 7 days ago__ (the Dependabot-like cooldown).
You need no manual updates, and the cooldown skips compromised releases
(such as [`v0.69.4`](https://github.com/aquasecurity/trivy/security/advisories/GHSA-69fq-xp46-6x23),
withdrawn after 3 hours).
Every SARIF file records the Trivy version (`tool.driver.version`),
so releases attest and publish it with the scans.
Every run downloads the vulnerability database.

> [!NOTE]
> Trivy does not scan GitHub Actions (it does not match them);
> `zizmor` reports their known vulnerabilities.

### GuardDog

[GuardDog](https://github.com/DataDog/guarddog) looks for malicious code
(heuristics such as obfuscation, exfiltration or typosquatting) in Python
dependencies and in the source of third-party actions used by
`.github/workflows` steps (`.github/workflows/*security-guarddog*.yml`).
Unlike `uv audit`, Trivy or `zizmor`, it does not rely on known advisories.
The workflow installs GuardDog (hash-locked) from the template's
`dev-security` group.

GuardDog scans Python dependencies per tier (the same tiers as the SBOMs):

<!-- pyml disable-num-lines 8 line-length-->

| Tier     | Dependencies                       | Scanned on                           |
| -------- | ---------------------------------- | ------------------------------------ |
| `core`   | `--no-default-groups`              | releases                             |
| `extras` | `--no-default-groups --all-extras` | every pull request, `main`, releases |

Both scans (`Security GuardDog Python` and `Security GuardDog Actions`)
must complete before a pull request can merge.

> [!NOTE]
> Heuristics produce false positives, so findings do not fail the check.
> Review them in the Security tab (dismissed alerts stay dismissed).
> On pull requests, findings go to the job summary, not the Security tab.

> [!IMPORTANT]
> GuardDog does not scan development dependencies. It downloads every
> package anew (about 1.5 seconds per package), so the template's own
> development dependencies (over 250 packages) would take around 8 minutes.

Excluded rules (`--exclude-rules` in the reusable workflow):

- `capability-*` (Python dependencies only): these rules flag normal
    behavior (file reads, process spawns, network access), around 90% of
    findings for Python packages. Actions get all rules: their capabilities
    (such as downloads or spawned processes) are rare and worth a review in
    the Security tab
- `repository_integrity_mismatch`: clones the full GitHub repository of
    every package and finds no issues in practice. With it, 68 dependencies
    took 10 minutes instead of 2 (one repository took over 5 minutes)

> [!WARNING]
> GuardDog checks maintainers' email domains with WHOIS (unclaimed or
> re-registered domains signal a risk of account takeover).
> [`harden-runner`](https://github.com/step-security/harden-runner)
> allowlists the WHOIS servers of the top-level domains in use.
> If the job warns about coverage and its log shows
> `Error trying to connect to socket`, the allowlist lacks a registry.
> Add it to the reusable workflow (see the domain's
> Internet Assigned Numbers Authority (IANA) entry).

Known limitations (the job warns when it cannot scan something):

- GuardDog reports success even if it fails to download a package
- the job skips actions referenced by a path inside a repository
    (such as `github/codeql-action/init`), `docker://` images,
    and actions used by composite actions in `.github/actions`
- the job scans each action once for every workflow that uses it,
    merges duplicate results and points alerts to the first such workflow

### CodeQL

[CodeQL](https://codeql.github.com/) only scans GitHub Actions workflows
(`.github/workflows/*security-codeql*.yml`).
Any finding fails a pull request. On `main` (push and weekly), the workflow
uploads the results to the Security tab, and releases attach them.

> [!IMPORTANT]
> A dismissed alert in the Security tab does not affect the check;
> you have to fix the findings.

> [!WARNING]
> GitHub's CodeQL _default setup_ rejects uploads of the advanced setup.
> `harden.yml` disables it (best effort), otherwise go to
> __Settings → Advanced Security → CodeQL analysis → ⋯__
> and select __Disable CodeQL__ (or __Switch to advanced__).
> If an organization security configuration enforces default setup,
> an organization owner has to change it.

> [!NOTE]
> Advanced setup needs no switch: the first upload enables code scanning
> for public repositories. Private repositories need
> GitHub Code Security, see
> [Without GitHub Code Security](#without-github-code-security).

### zizmor

[zizmor](https://github.com/zizmorcore/zizmor) audits the GitHub Actions
workflows (`check-github` in `pyproject.toml`) on pull requests, on `main`
(push and weekly) and during releases.

> [!IMPORTANT]
> Outside pull requests, the workflow installs zizmor from
> `open-nudge/opentemplate` (`dev-security` group) and runs it without
> configuration files (`--no-config`), so the project cannot change
> the attested results.
> Use inline `# zizmor: ignore[<audit>]` comments instead.

### Without GitHub Code Security

Private repositories need
[GitHub Code Security](https://docs.github.com/en/get-started/learning-about-github/about-github-advanced-security)
(formerly part of GitHub Advanced Security) for the Security tab.
Without it, set the `NO_GITHUB_CODE_SECURITY` configuration variable
(repository or organization) to any value (for example, `true`), which:

- skips CodeQL (the required check passes as skipped), as its
    [license](https://securitylab.github.com/tools/codeql/license/)
    does not allow scanning private code without GitHub Code Security
- skips uploads to the Security tab; each scanner lists findings in its
    job summary instead (checks still fail on findings)

> [!NOTE]
> The workflows still produce SARIF files and attach them to releases.
> Their attestation depends on `NO_GITHUB_ENTERPRISE_CLOUD`, not on this
> variable
> (see [release process](../release-your-project/process.md)).

> [!CAUTION]
> __The workflows ignore this escape hatch in public and internal
> repositories.__

### Conform

[`siderolabs/conform`](https://github.com/siderolabs/conform) enforces
DCO sign-off and GPG signatures. Change `.conform.yml` to adjust the checks.

## More resources

- [Threat Modeling Manifesto](https://www.threatmodelingmanifesto.org/)
- [CNCF Tag Security](https://tag-security.cncf.io/)
