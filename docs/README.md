<!--
SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
SPDX-FileContributor: szymonmaszke <github@maszke.co>

SPDX-License-Identifier: Apache-2.0
-->

# Documentation

Edit `mkdocs.yml` to change the properties of the documentation
(such as the theme or title).

## Sections

### Provided

The template provides these sections:

- Reference - code reference and public API documentation,
    __automatically generated from the codebase__
- For contributors - how to contribute to the project, guidelines,
    governance and similar
- Security - security-related information of the project
- Legal - legal information, licenses and similar
- Hall of fame - list of adopters and announcements

> [!TIP]
> See `mkdocs.yml` for more details

### Predefined

Predefined sections (each in a separate folder)
that you can fill with your content:

- [`tutorials`](./tutorials/README.md)
- [`how-tos`](./how-to/README.md)
- [`explanations`](./explanations/README.md)

> [!TIP]
> See the README.md in each folder for more details

> [!NOTE]
> If you do not need one of these sections, you do not have to delete it:
> the documentation skips sections without content.

### Advised

The template does not predefine these optional sections, but you can
add them:

- About - general information about the project that can include:
    - History - history of the project (naming, milestones, fun facts)
    - Alternatives - similar software and comparisons
    - Benchmarks - performance, possibly compared to alternatives
- FAQ - frequently asked questions
- Hall of fame additions, which can include:
    - Testimonials - quotes from adopters
    - Case studies - detailed stories of adopters
    - Sponsorship - information about sponsors
    - Acknowledgements - thank you notes
    - Contributors - list of contributors

## Resources

- [Diátaxis](https://diataxis.fr/) - a conceptual framework for documentation
