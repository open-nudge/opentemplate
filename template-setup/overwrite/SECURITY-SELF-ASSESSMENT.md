<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Security self-assessment of opentemplate

Source: https://tag-security.cncf.io/community/assessments/guide/self-assessment/

## Table of contents

- [Metadata](#metadata)
    - [Security links](#security-links)
- [Overview](#overview)
    - [Background](#background)
    - [Actors](#actors)
    - [Actions](#actions)
    - [Goals](#goals)
    - [Non-goals](#non-goals)
- [Self-assessment use](#self-assessment-use)
- [Security functions and features](#security-functions-and-features)
- [Project compliance](#project-compliance)
- [Secure development practices](#secure-development-practices)
    - [Deployment pipeline](#deployment-pipeline)
    - [Communication channels](#communication-channels)
    - [Ecosystem](#ecosystem)
- [Security issue resolution](#security-issue-resolution)
    - [Responsible disclosure practice](#responsible-disclosure-practice)
    - [Incident response](#incident-response)
- [Appendix](#appendix)

## Metadata

<!-- pyml disable-num-lines 21 line-length-->

| Category          | Resource                                                                                                   |
| ----------------- | ---------------------------------------------------------------------------------------------------------- |
| Assessment Stage  | Incomplete                                                                                                 |
| Creator           | open-nudge                                                                                                 |
| Software          | [https://github.com/open-nudge/opentemplate](https://github.com/open-nudge/opentemplate)                   |
| Website           | [https://open-nudge.github.io/opentemplate](https://open-nudge.github.io/opentemplate)                     |
| Security Provider | No                                                                                                         |
| Languages         | Python                                                                                                     |
| SBOM              | [https://github.com/open-nudge/opentemplate/releases](https://github.com/open-nudge/opentemplate/releases) |

### Security links

| Category          | Resource                                                                                                                                                 |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Security File     | [https://github.com/open-nudge/opentemplate/blob/main/SECURITY.md](https://github.com/open-nudge/opentemplate/blob/main/SECURITY.md)                     |
| Security Insights | [https://github.com/open-nudge/opentemplate/blob/main/SECURITY-INSIGHTS.yml](https://github.com/open-nudge/opentemplate/blob/main/SECURITY-INSIGHTS.yml) |
| Dependencies      | [https://github.com/open-nudge/opentemplate/blob/main/pyproject.toml](https://github.com/open-nudge/opentemplate/blob/main/pyproject.toml)               |
| Release Artifacts | [https://github.com/open-nudge/opentemplate/releases](https://github.com/open-nudge/opentemplate/releases)                                               |

## Overview

All-in-one Python template. One click. Everything included.

### Background

TBD

### Actors

- [opennudge](https://opennudge.com) - organization that provides core
    security features

### Actions

- Core security features come from
    [opentemplate](https://github.com/open-nudge/opentemplate) [](templateskip)

### Goals

TBD

### Non-goals

TBD

## Self-assessment use

The [opentemplate](https://github.com/open-nudge/opentemplate) [](templateskip)
template generated this self-assessment with basic security information
about the project.
__Extend it with project-specific security information.__

> [!IMPORTANT]
> [opennudge](https://opennudge.com)
> does not audit the project and does not independently assess
> or attest its security posture.

## Security functions and features

<!-- pyml disable-num-lines 5 line-length-->

| Component | Applicability | Description of Importance                                                                                                                                                                                                                                 |
| --------- | ------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| template  | Critical      | Base GitHub template of the repository by `opennudge`. Sets up the initial security posture (pipelines, prek, practices and hardening). See [`open-nudge/opentemplate`](https://github.com/open-nudge/opentemplate) [](templateskip) for more information |

## Project compliance

The project aims to meet these security standards:

- [Supply-chain Levels for Software Artifacts (SLSA)](https://slsa.dev/) -
    Build L3 for attested releases (public repositories, or private ones
    on GitHub Enterprise Cloud), L0 otherwise (without attestations)
- No third party has audited or verified the project

## Secure development practices

### Deployment pipeline

The core of the deployment pipeline uses these tools:

- [opentemplate](https://github.com/open-nudge/opentemplate) [](templateskip):
    see [](templateskip) [`open-nudge/opentemplate`](https://github.com/open-nudge/opentemplate)
    for more information

### Communication channels

You can reach out to us through
[Private Security Reporting](https://docs.github.com/en/code-security/security-advisories/guidance-on-reporting-and-writing-information-about-vulnerabilities/privately-reporting-a-security-vulnerability)
or through:

- means of communication provided on the
    [account page](https://github.com/open-nudge)
- an issue in the repository (somebody will get back to you)

### Ecosystem

This project is a part of the Python ecosystem.

## Security issue resolution

The [`open-nudge/opentemplate`](https://github.com/open-nudge/opentemplate)
security policy is in the
[`SECURITY.md`](https://github.com/open-nudge/opentemplate/blob/main/SECURITY.md)
file.

### Responsible disclosure practice

The [`open-nudge/opentemplate`](https://github.com/open-nudge/opentemplate)
accepts vulnerability reports as outlined in the security policy defined in
[`SECURITY.md`](https://github.com/open-nudge/opentemplate/blob/main/SECURITY.md#reporting-a-vulnerability)
file.

### Incident response

TBD

## Appendix

- The project meets most criteria of the
    [Best Practices Badge](https://www.bestpractices.dev/en)
    from the Open Source Security Foundation
- Some Scorecard checks give false negatives (such as no fuzzing),
    see `scorecard.yml` for more information
