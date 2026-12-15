#!/usr/bin/env sh

# SPDX-FileCopyrightText: © 2025, 2026 open-nudge <https://github.com/open-nudge>
# SPDX-FileContributor: szymonmaszke <github@maszke.co>
#
# SPDX-License-Identifier: Apache-2.0

# Check for required arguments
if [ "${#}" -lt 7 ]; then
  echo "Usage: $0 \
    <TEMPLATE_REPOSITORY> <REPOSITORY> \
    <TEMPLATE_OWNER> <OWNER> \
    <TEMPLATE_DESCRIPTION> <DESCRIPTION> \
    <EXCLUDE_LIST>"
  exit 1
fi

TEMPLATE_REPOSITORY="${1}"
REPOSITORY="${2}"
TEMPLATE_OWNER="${3}"
OWNER="${4}"
TEMPLATE_DESCRIPTION="${5}"
DESCRIPTION="${6}"
EXCLUDE_LIST="${7}"

# Build find exclude options
EXCLUDE_ARGS=""
if [ -n "${EXCLUDE_LIST}" ]; then
  for item in ${EXCLUDE_LIST}; do
    EXCLUDE_ARGS="${EXCLUDE_ARGS} -path ${item} -prune -o"
  done
fi

# enq: word splitting in EXCLUDE_ARGS is intentional
# shellcheck disable=SC2086
find . ${EXCLUDE_ARGS} -type f \
  -exec sh -c '
    process_file() {
      file="${1}"
      temp_file="${file}.tmp"
      echo "Processing: ${file}"

      # Environment and index() keep the values literal,
      # -v expands backslashes and gsub() expands ampersands
      OLD_REPO="${2}" NEW_REPO="${3}" \
        OLD_OWNER="${4}" NEW_OWNER="${5}" \
        OLD_DESC="${6}" NEW_DESC="${7}" \
        awk "
      function replace(text, old, new,    result, start) {
        while ((start = index(text, old)) > 0) {
          result = result substr(text, 1, start - 1) new;
          text = substr(text, start + length(old));
        }
        return result text;
      }
      /templateskip|SPDX-FileCopyrightText/ {
        print; next
      }
      {
        line = replace(\$0, ENVIRON[\"OLD_REPO\"], ENVIRON[\"NEW_REPO\"]);
        line = replace(line, ENVIRON[\"OLD_OWNER\"], ENVIRON[\"NEW_OWNER\"]);
        print replace(line, ENVIRON[\"OLD_DESC\"], ENVIRON[\"NEW_DESC\"]);
      }" "${file}" > "${temp_file}" && mv "${temp_file}" "${file}"
    }; process_file "$@"' _ {} \
    "${TEMPLATE_REPOSITORY}" "${REPOSITORY}" \
    "${TEMPLATE_OWNER}" "${OWNER}" \
    "${TEMPLATE_DESCRIPTION}" "${DESCRIPTION}" \;

echo "String replacements completed."
