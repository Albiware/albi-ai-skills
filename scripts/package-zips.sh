#!/usr/bin/env bash
# Builds one ZIP per skill in dist/, each holding <skill>/SKILL.md, for assistants that take an upload.
set -euo pipefail

repo_dir="$(cd "$(dirname "$0")/.." && pwd)"
dist_dir="${repo_dir:?}/dist"
mkdir -p "$dist_dir"

for skill_dir in "$repo_dir"/skills/*/; do
    skill_id="$(basename "$skill_dir")"
    if [ ! -f "$skill_dir/SKILL.md" ]; then
        continue
    fi
    zip_file="${dist_dir:?}/${skill_id:?}.zip"
    if [ -f "$zip_file" ]; then
        rm "$zip_file"
    fi
    (cd "$repo_dir/skills" && zip -q -r "$zip_file" "$skill_id/SKILL.md")
    echo "built dist/$skill_id.zip"
done

(cd "$dist_dir" && shasum -a 256 ./*.zip > SHA256SUMS)
echo "built dist/SHA256SUMS"
