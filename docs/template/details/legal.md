<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Legal

> [!CAUTION]
> This document is not legal advice. Consult a professional for legal questions.

This document outlines the legal aspects of `opentemplate`.

## Compliance and fixes

### REUSE compliance

Repositories created from this template follow the
[REUSE](https://reuse.software/) framework:

- Every file includes a Software Package Data Exchange
    ([SPDX](https://spdx.dev/use/specifications/)) header with `license` and
    copyright details.
- Headers are either language-specific comments or `<filename>.license`
    files for formats without comments.

> [!IMPORTANT]
> The SPDX headers name each contributor.
> See [`SPDX-FileContributor`](https://spdx.github.io/spdx-spec/v2.2.2/file-information/#8.14)
> for more details.

- The `prek` hook automatically adds missing headers (`fix-legal` in `pyproject.toml`).
- `check-legal` in `pyproject.toml` checks compliance after `fix-legal`.

### License compliance

CI checks the licenses of the distributed dependencies
(`project.dependencies` and `project.optional-dependencies`) against a list of
allowed [SPDX identifiers](https://spdx.org/licenses/) (`license.notice` in
`.trivy.yaml`). The list holds permissive and weak copyleft licenses that do
not affect the license of the project, for example:

> MIT, Apache-2.0, BSD-3-Clause, ISC, PSF-2.0, CC0-1.0, MPL-2.0, LGPL-3.0-only

Any other license (including unknown ones) fails the check.
The check skips dependency groups (such as `dev-tests`) and GitHub Actions,
because the project does not distribute them.

> [!IMPORTANT]
> The check does not run locally, so the first feedback comes from CI.

[Trivy](https://github.com/aquasecurity/trivy) checks the licenses of
the package environments installed from `uv.lock` per Python version and
operating system: `extras` (`core` included) and, on releases, also `core`
separately (`.github/workflows/_sbom.yml`, configured in `.trivy.yaml` and
`.trivyignore.yaml`).
It evaluates SPDX expressions (for example, `MIT OR GPL-3.0-only` passes,
`MIT AND GPL-3.0-only` does not).

The check runs on every pull request, weekly against `main` and the latest
release, and before every release
(`/tool:trivy/scope:licenses-<name>/language:python`, weekly and releases).

> [!NOTE]
> A pull request needs `Security SBOM Python Check` (results of every Python
> version and operating system) to pass before you can merge it. A failing
> check also blocks the release.

> [!WARNING]
> Trivy does not report dependencies without any license information;
> review such new dependencies manually.

## Adjustments

### Change the license

- Run `uv run reuse download <LICENSE-SPDX>`
    __and copy it over the [`/LICENSE`](../../LICENSE.md) file__
    (`prek` checks that both files are the same).
- Change the package license metadata to the new SPDX identifier.
    If no dedicated `/project` source exists for it, this is one of the
    remaining direct `[project]` edits in `pyproject.toml`.

### Configure license compliance

> [!IMPORTANT]
> Adjust the license checks to fit your project.

To update allowed licenses, change `license.notice` in `.trivy.yaml`
(exact SPDX identifiers).

Exceptions for single dependencies are `licenses` in `.trivyignore.yaml`.
Each one names the license, a glob of the package metadata path, and
optionally an `expired_at` date. The glob matches every Python version and
operating system, for example `**/<package>-*.dist-info/METADATA`.
If the license is acceptable, allow it instead.

> [!NOTE]
> Every release includes both files with attestations, so you can audit the
> allowed licenses and exceptions behind the released scans.

## Documents

- __[`/LICENSE`](../../LICENSE.md)__ (Apache-2.0 by default)
    must be a copy (not a symbolic link, which GitHub cannot detect)
    of the actual license file in `LICENSES/`.
- __`LICENSES/`__ folder has all project licenses
    (for example, `uv.lock` is [`CC0-1.0`](https://creativecommons.org/publicdomain/zero/1.0/deed.en)).
- __[`CODE_OF_CONDUCT.md`](../../CODE_OF_CONDUCT.md)__ follows the
    [Contributor Covenant](https://www.contributor-covenant.org/version/2/1/code_of_conduct/)
    and must remain unchanged.
- __[`DCO.md`](../../DCO.md)__ (Developer Certificate of Origin) must remain unchanged;
    sign off every commit ([details](https://wiki.linuxfoundation.org/dco)).
- __[`GOVERNANCE.md`](../../GOVERNANCE.md)__ outlines project governance.
- __`CITATION.cff`__ gives citation details

> [!TIP]
> See the [GitHub guide](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-citation-files)
> for more information.

## Code sources

- `pyproject.toml`
- `.github/workflows/*legal*.yml`
- `.github/workflows/_sbom.yml`
- `.trivy.yaml`
- `.trivyignore.yaml`
