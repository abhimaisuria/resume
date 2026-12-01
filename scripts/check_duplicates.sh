#!/usr/bin/env bash
# Custom quality gate: fail if any section, job entry or project title
# appears more than once in the resume (catches copy-paste mistakes).
#
# Usage: bash scripts/check_duplicates.sh resume.tex

file="${1:-resume.tex}"

# 1. Find every \section{...}, \entry{...} and \project{...} line,
#    keeping only the command and its first {title}.
# 2. Sort them so identical lines sit next to each other.
# 3. uniq -d prints only the lines that appear more than once.
duplicates=$(grep -oE '^[[:space:]]*\\(section|entry|project)\{[^}]*\}' "$file" \
  | sed -E 's/^[[:space:]]+//' \
  | sort \
  | uniq -d)

if [ -n "$duplicates" ]; then
  echo "Duplicate blocks found in $file:"
  while IFS= read -r line; do
    echo "::error file=$file::Duplicate: $line"
  done <<< "$duplicates"
  exit 1
fi

echo "No duplicate sections, entries or projects in $file"
