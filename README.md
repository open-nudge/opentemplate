<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# opentemplate

<!-- mkdocs remove start -->

<!-- enq: concise banner copy and link labels intentionally bypass prose rules -->

<!-- vale off -->

<!-- enq: badge markup contains generated URLs that cannot fit the line limit -->

<!-- pyml disable-num-lines 30 line-length-->

<p align="center">
    <em>All-in-one Python template. One click. Everything included.</em>
</p>

<div align="center">

<a href="https://pypi.org/project/opentemplate">![PyPI - Python Version](https://img.shields.io/pypi/v/opentemplate?style=for-the-badge&label=release&labelColor=grey&color=blue)
</a>
<a href="https://pypi.org/project/opentemplate">![Python Version from PEP 621 TOML](https://img.shields.io/python/required-version-toml?tomlFilePath=https%3A%2F%2Fraw.githubusercontent.com%2Fopen-nudge%2Fopentemplate%2Fmain%2Fpyproject.toml&style=for-the-badge&label=python&labelColor=grey&color=blue)
</a>
<a href="https://opensource.org/licenses/Apache-2.0">![License](https://img.shields.io/badge/License-Apache_2.0-blue?style=for-the-badge)
</a>
<a>![Coverage Hardcoded](https://img.shields.io/badge/coverage-100%25-green?style=for-the-badge)
</a>
<a href="https://scorecard.dev/viewer/?uri=github.com/open-nudge/opentemplate">![OSSF-Scorecard Score](https://img.shields.io/ossf-scorecard/github.com/open-nudge/opentemplate?style=for-the-badge&label=OSSF)
</a>

</div>

<p align="center">
✨ <a href="#features">Features</a>
🚀 <a href="#quick-start">Quick start</a>
📚 <a href="https://open-nudge.github.io/opentemplate">Documentation</a>
🤝 <a href="#contribute">Contribute</a>
👍 <a href="https://github.com/open-nudge/opentemplate/blob/main/ADOPTERS.md">Adopters</a>
📜 <a href="#legal">Legal</a>
</p>

______________________________________________________________________

<!-- mkdocs remove end -->

## Features

__opentemplate__ is a Python template which is:

- [__Truly open source__](https://open-nudge.github.io/opentemplate/template/about/philosophy):
    no tokens, no fees, no premium plans, open source software only
- [__Easy to use__](https://open-nudge.github.io/opentemplate/template/quickstart/usage):
    clone templated repo, run `uv run poe setup` and __focus on your code__
- [__State of the art__](https://open-nudge.github.io/opentemplate/template/details):
    best checkers for Python, YAML, Markdown, prose, and more unified
- [__Secure__](https://open-nudge.github.io/opentemplate/template/details/security):
    [SLSA Build L3](https://slsa.dev/spec/v1.0/levels#build-l3), [SBOMs](https://www.cisa.gov/sbom),
    [attestations](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations/using-artifact-attestations-to-establish-provenance-for-builds),
    [secured egress](https://github.com/step-security/harden-runner),
    [OSSF Best Practices](https://github.com/ossf/scorecard)
- [__Consistent__](https://open-nudge.github.io/opentemplate/template/configuration/basic):
    package metadata is static in `pyproject.toml`, while uv resolves
    dependencies into `uv.lock`
- [__Performant__](https://open-nudge.github.io/opentemplate/template/details/github-actions):
    parallel checks, builds, minimally-sized caches and checkouts

> [!IMPORTANT]
> __An [example repository using `opentemplate`](https://github.com/open-nudge/cogeol)__

> [!CAUTION]
> __All files in this repo will be copied to your project,
> using the title and description you provide.__

<!-- enq: prose checking resumes after the intentionally concise banner -->

<!-- vale on -->

### Code quality (Python focused)

> [!IMPORTANT]
> __Adjust the package metadata and tool configuration in `pyproject.toml`.__

- __Package manager:__ [`uv`](https://docs.astral.sh/uv/)
    (with [`poe`](https://poethepoet.natn.io/) tasks)
    and a single `uv run poe setup` manages everything
- __Testing:__ [`pytest`](https://docs.pytest.org/en/stable/)
    (with [`coverage`](https://coverage.readthedocs.io/en/7.9.1/),
    [`hypothesis`](https://hypothesis.readthedocs.io/en/latest/) for
    fuzzing, doctests, and [`mutmut`](https://mutmut.readthedocs.io/en/latest/)
    for on-demand mutation testing); __`uv` runs tests across all Python
    versions directly, WITHOUT [`tox`](https://tox.wiki/en/4.27.0/)
    or [`nox`](https://nox.thea.codes/en/stable/)__
- __Documentation:__ [`mkdocs`](https://www.mkdocs.org/) -
    __document once, have it everywhere (unified look on GitHub and hosted docs)__,
    [semantically versioned](https://semver.org/)
    (with [`mike`](https://github.com/jimporter/mike)).
    Docs come from docstrings checked for
    [coverage](https://github.com/econchick/interrogate),
    [broken links](https://github.com/lycheeverse/lychee)
    and [spelling](https://github.com/codespell-project/codespell).
    A workflow deploys them after each GitHub release with a clean
    [material design look](https://github.com/squidfunk/mkdocs-material)
- __Code formatting and linting:__ [`ruff`](https://github.com/astral-sh/ruff)
    (the template enables most checks, hand-picked for quality and ease of use),
    [`pyrefly`](https://github.com/facebook/pyrefly)
    for type checking
- __Each file gets a copyright notice with your git information__ -
    `prek` adds them automatically,
    see [REUSE](https://reuse.readthedocs.io/en/stable/) and
    [SPDX Licensing](https://spdx.dev/learn/handling-license-info/)
    for more information
- __Dependency license compliance__:
    [Trivy](https://github.com/aquasecurity/trivy) checks distributed Python
    dependencies (`project.dependencies` and optional dependencies)
    against the allowed licenses in `.trivy.yaml`. It runs per Python
    version and operating system as a required check on every pull request
- __Automated Python version updates__:
    [`cogeol`](https://pypi.org/project/cogeol/) keeps `pyproject.toml`
    (and GitHub Actions pipelines where necessary) on the
    __3 latest Python versions__. It follows the
    [Scientific Python SPEC0](https://scientific-python.org/specs/spec-0000/)
    deprecation and end-of-life policies
- __Other code linting__: checks for `YAML`, `Markdown`, `INI`, `JSON`, `prose`,
    all config files, `shell`, `GitHub Actions` -
    __all grouped as `check-<group>` and `fix-<group>` `poe` tasks__
- __Release to `PyPI` and `GitHub`__: make a
    [GitHub release](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases);
    each release gets an attestation and an immutable version through
    [`commition`](https://pypi.org/project/commition/)
- [__`prek`__](https://prek.j178.dev/): __runs all checks and fixers
    before each commit__, so you do not need to remember them
    (`uv run poe setup` also sets up `prek`)
- __Agent skills__: your package ships its own
    [agent skill](https://agentskills.io) (`src/<package>/.agents/skills`,
    included in the wheel), while `uv run poe setup` links skills shipped
    by installed packages into `.agents/skills`

### Security

> [!IMPORTANT]
> __You get everything that follows by default, with one click__

- [__Hardening__](https://open-nudge.github.io/opentemplate/latest/template/quickstart/installation/#hardening):
    the setup workflow opens an issue with steps to enable rulesets,
    branch protection, mandatory reviewers and necessary signatures
    ([see an example](https://github.com/open-nudge/opentemplate/issues/1)).
    If you follow the instructions in the issue, the `harden.yml` workflow
    __does this automatically__.
- [__SLSA Build L3 provenance__](https://slsa.dev/spec/v1.0/levels#build-l3):
    a reusable workflow that runs no project code builds the wheel
    and source distributions, and a separate job
    [attests](https://github.com/actions/attest) their digests.
    The workflow attaches the signed bundle to each release and uploads
    it to PyPI (public repositories or GitHub Enterprise Cloud,
    after `harden.yml` pins the reusable workflows)
- [__SLSA Verification Summary Attestation__](https://slsa.dev/spec/v1.2/verification_summary)
    (VSA): a workflow checks the build provenance of the distributions
    and attests the SLSA Build level they reach
- __[Software Bills of Materials](https://www.cisa.gov/sbom) (SBOMs)__:
    generated per Python version, operating system and dependency group,
    and embedded in the wheel ([PEP 770](https://peps.python.org/pep-0770/)).
    The workflow __[attests](https://github.com/actions/attest) each one__
    and attaches it to the release
- __Static security analysis tools__: [`uv audit`](https://docs.astral.sh/uv/)
    checks against the
    [Open Source Vulnerabilities (OSV) database](https://osv.dev/), and
    [`semgrep`](https://semgrep.dev/) monitors code quality and security.
    [`guarddog`](https://github.com/DataDog/guarddog) detects malicious runtime
    dependencies and actions,
    [`zizmor`](https://github.com/zizmorcore/zizmor) and
    [CodeQL](https://codeql.github.com/) check workflows,
    and [`trufflehog`](https://github.com/trufflesecurity/trufflehog)
    looks for leaked secrets
- __Reusable workflows__: OpenTemplate tests its own workflow changes through
    local references. The `harden.yml` workflow converts those references to
    `open-nudge/opentemplate/.github/workflows/<workflow>.yml@<commit-SHA>`
    calls to the latest OpenTemplate
    `main` commit, so generated repositories receive pinned pipeline updates.
- __Pinned dependencies__: the template pins all dependencies
    (GitHub Actions, `prek` and `uv.lock`) to specific versions, and
    [Dependabot](https://docs.github.com/en/code-security/dependabot)
    opens weekly pull requests (one per ecosystem)
- __Monitored egress in GitHub Actions__: [`harden-runner`](https://github.com/step-security/harden-runner)
    with a __minimal allowlist of domains__ the workflows need
- __Security documentation__: `SECURITY.md`, `SECURITY-INSIGHTS.yml`,
    `SECURITY-SELF-ASSESSMENT.md` (the only security file you update
    by hand before a release), and `SECURITY-DEPENDENCY.md`
    define high-quality security policies

> [!TIP]
> See [this example release](https://github.com/open-nudge/opentemplate/releases/tag/v0.1.3)
> for all the security artifacts listed earlier.

> [!NOTE]
> Although __around 100__ workflows help you keep quality high,
> __most of them reuse the same workflow__,
> which keeps them maintainable and extendable.

### GitHub

- __GitHub Actions cache__ - after each merge
    to the `main` branch, workflows cache dependencies __per group and
    per operating system__ for faster runs
- __Minimal checkouts and triggers__ - each workflow
    __runs only when relevant paths change__ and uses
    [`sparse-checkout`](https://github.blog/open-source/git/bring-your-monorepo-down-to-size-with-sparse-checkout/)
    when possible to transfer less data.
    __Great for large repositories with many files and a long history__
- __Templates__: __every possible template included__ (discussions,
    issues, pull requests - each extensively described)
- __Predefined labels__ - a workflow labels each pull request
    based on changed files (setup creates over `20` labels,
    such as `docs`, `tests`, `deps` or `config`).
    __No need to specify the [semver](https://semver.org/) `scope`
    of a commit anymore__
- __Open source documents__: `CODE_OF_CONDUCT.md`,
    `CONTRIBUTING.md`, `ROADMAP.md`, `CHANGELOG.md`, `CODEOWNERS`, `DCO`,
    and much more - all added automatically and linked to your
    Python documentation
- __Release changelog__: [`git-cliff`](https://git-cliff.org/) - commits
    automatically divided based on `labels`, `types`, human or bot authors,
    and linked to appropriate issues and pull requests
- __Config files__: [editorconfig](https://editorconfig.org/), `.gitattributes`,
    always the latest Python, AI agents skills, `.gitignore` and more.
- __Commit checks__: verification of signatures, commit messages,
    Developer Certificate of Origin (DCO) signing, no commit to the main
    branch policy (with [conform](https://github.com/siderolabs/conform))

## Comparison

- Broader scope than other [`cookiecutter`](https://github.com/cookiecutter/cookiecutter)
    templates (for example, one-click and one-command setup, security,
    GitHub Actions, docs, rulesets, deprecation policies,
    automated copyrights and more).
    Check the [cookiecutter-uv template](https://github.com/fpgmaas/cookiecutter-uv)
    or the [cookiecutter-pypackage template](https://github.com/audreyfeldroy/cookiecutter-pypackage)
    to compare for yourself.
- Truly free and open source software (FOSS): no freemium, no paid plans
    and no tokens, unlike commercial offerings such as
    [`snyk`](https://snyk.io/). It also focuses on Python and sticks with
    tools developers know (their own environment and the GitHub interface).

> [!TIP]
> See the detailed comparison in the
> [documentation](https://open-nudge.github.io/opentemplate/latest/template/about/comparison/)

## Quick start

### Installation

> [!NOTE]
> [Install `uv`](https://docs.astral.sh/uv/getting-started/installation/)
> (if you do not have it already), for Linux or macOS:

```sh
curl -LsSf https://astral.sh/uv/install.sh | sh
```

1. Create a new GitHub repository from this template
    (the green `Use this template` button)
1. Name your repo (__use underscores `_`, not hyphens `-`__)
1. Add a project description (__necessary__)
1. __Wait for the setup commit__
    (made by `github-actions[bot]`, it can take a few minutes)
1. Clone the repository
1. Run `uv run poe setup` locally to set up the development environment

> [!TIP]
> For more details read the
> [documentation](https://open-nudge.github.io/opentemplate/template/quickstart/installation)

### Usage

1. Create a new branch
1. Optionally adjust package metadata (such as `dependencies`, `keywords`,
    or `classifiers`) in `[project]` in `pyproject.toml`. `prek` runs
    `uv lock` on every commit, and Dependabot updates `uv.lock` weekly
    (releases at least a week old) and on security advisories
1. Write code in `/src/<project_name>` and tests in `/tests`
1. Commit and push your changes with `git add`, `git commit` and `git push`
1. `prek` guides you through the process

> [!TIP]
> For more details read the
> [documentation](https://open-nudge.github.io/opentemplate/template/quickstart/usage)

### Examples

> [!CAUTION]
> Click each example to see it in action.

<details>
  <summary><b><big>Run checkers or fixers manually</big></b> (click me)</summary>
&nbsp;

```sh
> uv run poe check-<group> [FILE1, FILE2, ...] # uv run poe fix-<group>
```

For example, to check __all Python files__:

```sh
> uv run poe check-python
```

To check `/src/__init__.py`:

```sh
> uv run poe check-python src/__init__.py
```

To run all checks and fixers together (through `prek`):

```sh
> uv run poe fix-all
```

</details>

<details>
  <summary><b><big>Adjust the template</big></b> (click me)</summary>
&nbsp;

> Configure package metadata directly in the static `[project]` fields
> in `pyproject.toml`.

Common package metadata changes in `pyproject.toml`:

- Add runtime dependencies in `[project].dependencies`
- Add package keywords in `[project].keywords`
- Add package classifiers in `[project].classifiers`

Advanced tool and development changes still belong in `pyproject.toml`:

- Add dev dependencies under `[dependency-groups]`
    (each named `dev-<group>`)
- Change `[tool.poe.tasks]` for custom commands
    (`check-<group>` or `fix-<group>`; the latter changes files)
- Use `[tool.<name>]` to adjust specific tool configuration

> __Changes to these sections affect `prek` and `GitHub Actions`__

</details>

<details>
  <summary><b><big>Disable a prek check</big></b> (click me)</summary>
&nbsp;

> Disable checks with caution.

`prek.toml` defines the `prek` checks.

Disable a check with the `SKIP` environment variable:

```sh
SKIP="<group1>,<group2>" git commit -m <message>
```

For example, this command skips the `DCO` and `ini` checks
and the Python fixes (they would change files):

```sh
SKIP="dco,ini,fix-python" git commit -m <message>
```

For details, see the `id` fields in `prek.toml`.

> Some commands have both `<group>-fix` and `<group>-check`
> for different actions.

</details>

<details>
  <summary><b><big>Disable GitHub Actions checks</big></b> (click me)</summary>
&nbsp;

> Disable checks with caution.

To skip them for a commit, add one of these strings
to its message:

- `[skip ci]`
- `[ci skip]`
- `[no ci]`
- `[skip actions]`
- `[actions skip]`

> You can also merge pull requests __even if the checks fail__.

</details>

<!-- mkdocs remove start -->

## Contribute

We welcome your contributions. Start here:

- [Code of Conduct](/CODE_OF_CONDUCT.md)
- [Contributing Guide](/CONTRIBUTING.md)
- [Roadmap](/ROADMAP.md)
- [Changelog](/CHANGELOG.md)
- [Report security vulnerabilities](/SECURITY.md)
- [Open an Issue](https://github.com/open-nudge/opentemplate/issues)

## Legal

- _open-nudge_ licenses this project under the _Apache 2.0 License_ - see
    the [LICENSE](https://github.com/open-nudge/opentemplate/blob/main/LICENSE)
    file for details.
- _open-nudge_ holds the copyright of this project - each file
    includes its copyright notice.

<!-- mkdocs remove end -->
