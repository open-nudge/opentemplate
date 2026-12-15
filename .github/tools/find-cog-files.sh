#!/usr/bin/env bash

# SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
# SPDX-FileContributor: szymonmaszke <github@maszke.co>
#
# SPDX-License-Identifier: Apache-2.0

# Find all files with cog tags in a directory
# fix-generation and check-generation in pyproject.toml use this list
# as the files to update
DIRECTORY="${1:-.}"

git -C "${DIRECTORY}" grep -lz '\[\[\[cog' -- ':!uv.lock'
