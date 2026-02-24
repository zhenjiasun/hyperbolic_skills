#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="hyperbolic-gpu"
OUTPUT="${SKILL_DIR}.skill"

# Validate skill directory exists
if [ ! -d "${SKILL_DIR}" ]; then
    echo "Error: ${SKILL_DIR}/ directory not found"
    exit 1
fi

# Validate SKILL.md exists
if [ ! -f "${SKILL_DIR}/SKILL.md" ]; then
    echo "Error: ${SKILL_DIR}/SKILL.md not found"
    exit 1
fi

# Validate frontmatter has required fields
if ! head -20 "${SKILL_DIR}/SKILL.md" | grep -q "^name:"; then
    echo "Error: SKILL.md missing 'name' in frontmatter"
    exit 1
fi

if ! head -20 "${SKILL_DIR}/SKILL.md" | grep -q "description:"; then
    echo "Error: SKILL.md missing 'description' in frontmatter"
    exit 1
fi

# Package
rm -f "${OUTPUT}"
zip -r "${OUTPUT}" "${SKILL_DIR}/" -x "${SKILL_DIR}/.DS_Store" "*/.DS_Store"

echo "Built ${OUTPUT} ($(du -h "${OUTPUT}" | cut -f1))"
echo "Contents:"
unzip -l "${OUTPUT}"
