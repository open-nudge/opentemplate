<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Tests

This document outlines the testing process of `opentemplate`-based projects.

## Features

- Uses [`pytest`](https://github.com/pytest-dev/pytest) for testing.
- Collects doctests from source modules.
- Runs `python` code blocks from markdown files in `docs`
    and from docstrings with
    [`pytest-markdown-docs`](https://github.com/modal-labs/pytest-markdown-docs)
    (use `python notest` to skip a block).
- __Blocks network access__ in tests with
    [`pytest-socket`](https://github.com/miketheman/pytest-socket);
    mark tests with `@pytest.mark.enable_socket` to allow it.
- Fails tests that run longer than `300` seconds with
    [`pytest-timeout`](https://github.com/pytest-dev/pytest-timeout).
- Provides the `mocker` fixture through
    [`pytest-mock`](https://github.com/pytest-dev/pytest-mock).
- Annotates failures inline in GitHub pull requests with
    [`pytest-github-actions-annotate-failures`](https://github.com/pytest-dev/pytest-github-actions-annotate-failures).
- Reports the `10` slowest tests and a summary of all non-passed outcomes.
- Measures test coverage with [`coverage`](https://github.com/nedbat/coveragepy)
    (default threshold: `100%`).
- __Local testing:__ Runs on the latest three Python versions,
    as [SPEC 0](https://scientific-python.org/specs/spec-0000/) recommends.
- __CI testing:__ Runs on different Python versions and
    operating systems (Linux, macOS, Windows) with GitHub Actions.
- __Randomized test execution__ ensures independence.
- Includes [`Hypothesis`](https://github.com/HypothesisWorks/hypothesis)
    for property-based testing.

> [!NOTE]
> `opentemplate` does not use `tox`; instead, it runs tests with different
> interpreters locally and across CI runners.

## Write tests

- All tests are in the `tests` directory, named `test_.py`.
- Tests must follow `pytest` style.
- __Recommended:__ Use [`Hypothesis`](https://github.com/HypothesisWorks/hypothesis)
    for property-based testing, which
    [OpenSSF Scorecard](https://github.com/ossf/scorecard) requires.

> [!TIP]
> `opentemplate` does not enforce a testing style, but approaches such as
> Test Driven Development or Behavior Driven Development can help.

## Checks and fixes

Document, format, and type your tests: the same checks run on them as on
regular source code.

> [!TIP]
> See the [Python section](python.md) for more information.

## Adjustments

> [!NOTE]
> All changes apply to the CI as well.

- To change coverage requirements, update the `fail_under`
    flag in `[tool.coverage.report]` section in `pyproject.toml`
- To change mutation testing, update the `[tool.mutmut]` section
    in `pyproject.toml`.
- To change default `pytest` options (network, markdown tests, timeout
    with the `timeout` key), update the `[tool.pytest.ini_options]` section
    in `pyproject.toml`.
- To change the test runner, update the `tests-coverage` script in
    the `pyproject.toml` file.

## Code sources

- `pyproject.toml`
- `.github/workflows/*tests*.yml`
- `.github/workflows/*typing*.yml`
