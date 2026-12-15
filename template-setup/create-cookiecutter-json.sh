#!/usr/bin/env sh

# SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
# SPDX-FileContributor: szymonmaszke <github@maszke.co>
#
# SPDX-License-Identifier: Apache-2.0

# enq: no need for this check as we'll run in bash only environments
# shellcheck disable=SC3040,SC2312
set -eu

#######################################
#
# Create the cookiecutter.json file.
#
# The template-setup workflow runs this script.
#
# See .github/workflows/template-setup.yml
#
# Args:
#   Pairs of key and value.
#   Pass an even number of arguments.
#   WARNING: the script does not check the argument count
#
#######################################

cat << _EOT_ > "${1}"
{
$(
shift
for _ in $(seq 1 2 $#); do
  echo "    \"${1}\": ${2},"
  shift 2
done)
    "_copy_without_render": [
        ".github/actions",
        ".github/workflows",
        ".git",
        "template",
        "cliff.toml"
    ]
}
_EOT_
