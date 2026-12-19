<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Release process

To release a new version, push a tag of a `main` commit.
Sign the tag with a GPG or SSH key added to your GitHub account
and use the release notes as its message:

```sh
git tag --sign vX.Y.Z --message "<release notes>"
git push origin vX.Y.Z
```

Repeat `--message` for more paragraphs, use `--file <notes.md>`
or omit both to write the notes in your editor.

> [!CAUTION]
> Rulesets reject tags that do not match `vX.Y.Z`
> and tags pushed by anyone other than repository admins.

> [!IMPORTANT]
> Only tags whose signature GitHub verifies get a release.
> Lightweight, unsigned or unverifiable tags (signed with gitsign or with
> a key not added to the tagger's GitHub account) fail before the package
> upload. You cannot delete tags, so push a new version instead
> (see [tag verification](#tags)).

The tag triggers all necessary pipelines, which create a draft
[GitHub release](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases)
with all assets, upload the package to PyPI, and publish the release.
Then they push the documentation to `gh-pages` and deploy it to GitHub Pages.

> [!TIP]
> Pull requests that change the release run it (`release-test.yml`)
> without attesting or publishing anything.

> [!NOTE]
> The pipelines create the changelog (release description)
> and put the tag message (if any) before it.

> [!CAUTION]
> Do not create GitHub releases through `Releases` → `Draft a new release`.
> Drafts trigger no workflows, so the release stays incomplete.

> [!WARNING]
> Merging to `main` __does not__ trigger package or documentation releases.

## Versioning

This project uses a __double versioning__ scheme based on [Semantic Versioning](https://semver.org/):

- __Public version__ – The official release version (for example, `v1.2.0`).
- __Python version__ – Automatically generated from commits
    and independent of the public version.

### Rationale

Public versions announce the release to the audience
(mainly for marketing purposes).
The Python version keeps semantic consistency (needed by package users).
This approach also improves security: it prevents automated
`tag` pushes to `main` (no `bot` automerges).

### Public version

Public releases follow [Semantic Versioning](https://semver.org/) and trigger:

- Package release to `PyPI` (__for public repositories__, versioned by Python version).
- Documentation updates (versioned by `mike` on the `gh-pages` branch,
    deployed to GitHub Pages with
    [`actions/deploy-pages`](https://github.com/actions/deploy-pages)).
- Artifact generation (such as
    [Software Bill of Materials (SBOM)](https://www.cisa.gov/sbom)).

### Python version

Managed automatically based on commit messages:

- `fix` → Patch version update
- `feat` → Minor version update
- `BREAKING` (or `!` after the type) → Major version update

> [!TIP]
> Check out [comver](https://github.com/open-nudge/comver)
> for details about Python version calculations.

> [!NOTE]
> Commits that do not change `src/` or `pyproject.toml` keep the Python
> version. If PyPI already has that version, the release skips the upload.

> [!WARNING]
> PyPI never accepts a file name twice, even after its deletion
> (also by a since deleted project of the same name, owned by anyone).
> If the upload fails with `This filename was previously used`,
> push a `fix` commit that changes `src/` or `pyproject.toml`, then tag it.

## Artifacts

Releases include only attested artifacts:

- __Python package__ ([packaging guide](https://packaging.python.org/en/latest/tutorials/packaging-projects/)),
    its wheel has a CycloneDX SBOM of itself
    ([PEP 770](https://peps.python.org/pep-0770/), created by
    [python-sbom](https://github.com/tox-dev/python-sbom))

- [uv audit](https://docs.astral.sh/uv/),
    [Semgrep](https://semgrep.dev/docs/cli-reference),
    [zizmor](https://github.com/zizmorcore/zizmor),
    [GuardDog](https://github.com/DataDog/guarddog) (core, extras and actions)
    and [CodeQL](https://codeql.github.com/) SARIFs, named
    `security-<tool>-<commit SHA>.sarif`
    (CodeQL not available [without GitHub Code Security](../details/security.md#without-github-code-security))

- __Software Bills of Materials (SBOMs)__ ([CISA guide](https://www.cisa.gov/sbom))
    and [Trivy](https://github.com/aquasecurity/trivy) scans (SARIF)
    of the Python ones (vulnerabilities, licenses of `core` and `extras`):

    1. Python package with its `core`, `extras` and `dev` dependencies
        per Python version and per operating system
        (with [CycloneDX](https://github.com/CycloneDX/cyclonedx-python))

    1. GitHub Actions of the project and of the reusable workflows
        (extracted from `uses:` references, see `sbom-actions` in `pyproject.toml`)

    1. REUSE SBOM ([docs](https://reuse.readthedocs.io/en/stable/man/reuse-spdx.html))

- __Trivy configuration__ of these scans (`trivy-config-<commit SHA>.yaml`
    and `trivy-ignore-<commit SHA>.yaml`, copies of `.trivy.yaml` and
    `.trivyignore.yaml`), so you can audit allowed licenses and ignored findings

- `<asset>.sigstore.jsonl` for every other asset: attestation bundles
    ([`actions/attest`](https://github.com/actions/attest)) for offline verification

## Attestations

> [!IMPORTANT]
> Public and internal repositories created from `open-nudge/opentemplate`
> (and private ones on GitHub Enterprise Cloud) meet Build L3 of
> Supply-chain Levels for Software Artifacts (SLSA).

> [!WARNING]
> Private repositories without GitHub Enterprise Cloud
> (`NO_GITHUB_ENTERPRISE_CLOUD` variable set) do not have any SLSA
> attestations, so they are L0.

An `open-nudge/opentemplate` reusable workflow produces every signed release
asset, and a separate job __in the same workflow__ attests it.
Before the release workflow attaches an artifact, it checks the artifact
against the attestation of the workflow that produced __it__:

<!-- pyml disable-num-lines 8 line-length-->

| Asset                                              | Signer workflow       |
| -------------------------------------------------- | --------------------- |
| Wheel and source distribution                      | `_release-build.yml`  |
| Wheel and source distribution (VSA)                | `_release-vsa.yml`    |
| SBOMs, their Trivy SARIFs and configuration        | `_sbom.yml`           |
| uv audit, Semgrep, zizmor, GuardDog, CodeQL SARIFs | `_release-sarifs.yml` |

> [!NOTE]
> The release notes (changelog) and documentation have no attestation
> (their build runs project code, __not `open-nudge/opentemplate`__ code),
> so the release does not attach them.

The release fails __if it has any unexpected asset__.

> [!IMPORTANT]
> The workflow uploads the package to PyPI after all earlier steps succeed,
> then publishes the release. If any step fails, the release stays a draft.
> Published releases are
> [immutable](https://docs.github.com/en/code-security/concepts/supply-chain-security/immutable-releases)
> (enabled by `harden.yml`): nobody can change their assets and tag.

The distributions carry
[SLSA Build Provenance](https://slsa.dev/spec/v1.0/provenance)
([SLSA Build L3](https://slsa.dev/spec/v1.0/levels#build-l3)
for attested releases, see [Attestations](#attestations)).

> [!WARNING]
> Run `harden.yml` before you release, otherwise the release fails.

> [!NOTE]
> `open-nudge/opentemplate` is SLSA L2 itself as it relies on its own build.

> [!WARNING]
> The release builds only commits of the default branch (merged through
> reviewed pull requests). Follow the default release approach of
> `open-nudge/opentemplate`.

> [!WARNING]
> Private repositories without GitHub Enterprise Cloud must opt out,
> otherwise their release fails. To opt out, set the
> `NO_GITHUB_ENTERPRISE_CLOUD` configuration variable to any
> value, for example `true` (at the
> [organization or repository level](https://docs.github.com/en/actions/how-tos/write-workflows/choose-what-workflows-do/use-variables#defining-configuration-variables-for-multiple-workflows)).
> The release then creates and attaches no attestations.
> __This escape hatch has no effect on public and internal repositories.__

## Verifications

To check an artifact, run:

```sh
gh attestation verify <asset> \
  --bundle <asset>.sigstore.jsonl \
  --repo <owner>/<repo> \
  --signer-workflow open-nudge/opentemplate/.github/workflows/<signer> \
  --signer-digest <sha> \
  --source-ref refs/tags/<tag> \
  --deny-self-hosted-runners
```

where `<signer>` comes from the earlier table and `<sha>` is the template
commit the project pins (`@<sha>` in its `.github/workflows`).

> [!NOTE]
> Drop `--bundle` to fetch the attestations from GitHub instead.

The same command verifies files downloaded from PyPI (the provenance
identifies files by their digest). PyPI also hosts this provenance
([PEP 740](https://peps.python.org/pep-0740/))
next to its publish attestation, signed by the project's `release.yml`
(trusted publishing does not support reusable workflows,
[`pypi/warehouse#11096`](https://github.com/pypi/warehouse/issues/11096)).
Check both with
[`pypi-attestations`](https://github.com/pypi/pypi-attestations):

```sh
pypi-attestations verify pypi \
  --repository https://github.com/<owner>/<repo> \
  pypi:<asset>
```

Make sure the commit belongs to the template (and not to a fork of it).
The following command must output `ahead` or `identical`:

```sh
gh api repos/open-nudge/opentemplate/compare/<sha>...main --jq .status
```

The wheel's digest covers the wheel's own SBOM (the SBOM is inside the wheel).
Every other SBOM also gets an attestation __against the wheel and source
distribution__ (subject: distribution digest, predicate: the SBOM).
The workflow creates it __only after it verifies the SBOM's provenance__.

The attestation of the SBOM file proves where the file came from.
This one binds its content to the artifact you have:
from the wheel's digest alone, verifiers (or policy engines) can check:

- its SBOMs, without relying on file names
- that the SBOM describes an environment with the wheel installed.

The bundles of the distributions include these attestations.

> [!WARNING]
> The workflow creates SBOMs in an environment where dependencies' code can
> run (for example, source distribution builds). Their __content__ is only
> as trustworthy as the dependencies. The attestation proves which
> workflow produced them, not that their content is correct.

Check them with
`--signer-workflow` set to `_sbom.yml` and
`--predicate-type https://cyclonedx.org/bom`
(or `https://spdx.dev/Document/v2.2` for the REUSE SBOM).

The distributions also carry a
[Verification Summary Attestation](https://slsa.dev/spec/v1.2/verification_summary)
(VSA), created __after their build provenance passes verification__
(policy: `.github/actions/attestation-verify/action.yml` at `<sha>`).
Its `inputAttestations` list the verified provenance statements
(digest of the signed in-toto statement, not of the bundle):

```sh
jq -r .dsseEnvelope.payload <asset>.sigstore.jsonl | base64 -d | sha256sum
```

Consumers can check the verified SLSA level instead of the provenance:

```sh
gh attestation verify <asset> \
  --bundle <asset>.sigstore.jsonl \
  --repo <owner>/<repo> \
  --predicate-type https://slsa.dev/verification_summary/v1 \
  --signer-workflow open-nudge/opentemplate/.github/workflows/_release-vsa.yml \
  --signer-digest <sha> \
  --source-ref refs/tags/<tag> \
  --deny-self-hosted-runners \
  --format json \
  | jq '.[].verificationResult.statement.predicate.verifiedLevels'
```

It outputs `["SLSA_BUILD_LEVEL_3"]`
(`["SLSA_BUILD_LEVEL_2"]` for `open-nudge/opentemplate` itself).

As published releases are immutable (see [Attestations](#attestations)),
GitHub also creates a
[release attestation](https://docs.github.com/en/code-security/concepts/supply-chain-security/immutable-releases)
of the tag, its commit and the release assets. Check the release
and a downloaded asset with:

```sh
gh release verify <tag> --repo <owner>/<repo>
gh release verify-asset <tag> <asset> --repo <owner>/<repo>
```

> [!NOTE]
> These prove the asset belongs to the published release, __not which workflow
> produced it__. Use them alongside `gh attestation verify`.
> __This check does not work for source code archives generated by GitHub__
> ([docs](https://docs.github.com/en/code-security/how-tos/secure-your-supply-chain/secure-your-dependencies/verify-release-integrity)).

### Tags

`release.yml` releases only tags whose signature GitHub verifies
(GPG or SSH key added to the tagger's GitHub account).
It checks the signature with the
[Git tags API](https://docs.github.com/en/rest/git/tags)
before it creates the release. Check a tag the same way with:

```sh
sha="$(gh api repos/<owner>/<repo>/git/ref/tags/<tag> --jq .object.sha)"
gh api "repos/<owner>/<repo>/git/tags/${sha}" --jq .verification
```

## Changelog

[git-cliff](https://github.com/orhun/git-cliff)
(configured in `pyproject.toml`) generates the changelog:

- The latest version's changelog becomes the release description.
- `CHANGELOG.md` inside the repository links to GitHub releases

The changelog includes:

- Public version, date, and comparison link
- Commit statistics (such as commits by humans compared to bots,
    and commit types, for example security, tests and legal)
- Python changes (Breaking, Features, Security fixes, Fixes, Bots);
    security fixes are `fix` commits with a `CVE` or `GHSA` ID in the title,
    linked to its advisory
- Other changes (same structure as Python changes)
- Each commit includes message, author, and metadata (if available)

> [!TIP]
> Read more about changelogs in the [FAQ](../about/faq.md)

## Customization

To adjust this process, edit:

- `.github/workflows/release.yml`

- `pyproject.toml`:

    1. `[tool.git-cliff]` – Changelog settings

    1. `[dependency-groups]` → `dev-release` – SBOM dependencies

> [!IMPORTANT]
> Reusable workflows run from the template commit pinned in
> `.github/workflows` (`@<sha>`), so changes to their local copies have no
> effect. The distribution build also uses that commit's `pyproject.toml`,
> except for `[project]`, which comes from the project. It ignores the
> project's other build settings, such as `[tool.hatch]` or `hatch.toml`.
> To change them, fork the template and point `uses:` to the fork
> (the fork's workflows then sign the attestations).

## Code sources

- `pyproject.toml`
- `.github/workflows/release.yml`
- `.github/workflows/_release.yml`
- `.github/workflows/release-test.yml`
- `.github/workflows/_release-upload.yml`
- `.github/workflows/_release-sarifs.yml`
- `.github/workflows/_security-sarifs.yml`
- `.github/workflows/_release-changelog.yml`
- `.github/workflows/_release-docs.yml`
- `.github/workflows/_release-build.yml`
- `.github/workflows/_release-vsa.yml`
- `.github/workflows/_release-sboms.yml`
- `.github/workflows/_sbom.yml`
- `.github/workflows/_security-upload.yml`
- `.github/actions/dist-build/action.yml`
- `.github/actions/attestation-verify/action.yml`
- `.github/actions/digests-verify/action.yml`
- `.github/actions/pypi-provenance/action.yml`
- `.github/actions/pages-update/action.yml`
- `.github/actions/release-version/action.yml`
