---
# SPDX-FileCopyrightText: © 2026 open-nudge <https://github.com/open-nudge>
# SPDX-FileContributor: szymonmaszke <github@maszke.co>
#
# SPDX-License-Identifier: Apache-2.0

name: "documentation"
description: "When and where to write and update documentation."
license: "Apache-2.0"
metadata:
    author: "open-nudge" # templateskip
    documentation: "https://open-nudge.github.io/opentemplate" # templateskip
    repository: "https://github.com/open-nudge/opentemplate" # templateskip
---

## Where

Create documentation **ONLY** in these paths, in this order:

1. Documentation FOR DEVELOPERS:

    1. `src/README.md` - source description
    2. `tests/README.md` - tests description
    3. `SECURITY-SELF-ASSESSMENT.md` - description of project's security
        posture (**ONLY** TBD sections)

2. Documentation FOR USERS:

    1. `README.md` - project description (**ONLY** sections
        "Features" and "Quick start", including "Usage")
    2. `docs/tutorials` - tutorials FOR USERS, see `docs/tutorials/README.md`
    3. `docs/how-to` - how-to guides FOR USERS, see `docs/how-to/README.md`
    4. `docs/explanations` - explanatory guides FOR USERS, see `docs/explanations/README.md`

## Notes

- The documentation build generates the public API reference
    from `/src` docstrings

## Resources

- https://diataxis.fr/ - for `docs/tutorials`, `docs/how-to` and
    `docs/explanations`
