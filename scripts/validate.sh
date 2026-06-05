#!/usr/bin/env bash
set -euo pipefail

status=0
pass(){ printf "PASS %s
" "$1"; }
fail(){ printf "FAIL %s
" "$1"; status=1; }

required=(README.md LICENSE CONTRIBUTING.md SECURITY.md CHANGELOG.md ROADMAP.md)
for f in "${required[@]}"; do
  [ -s "$f" ] && pass "required file: $f" || fail "missing file: $f"
done

found=0
for skill in skills/*/SKILL.md; do
  [ -e "$skill" ] || continue
  found=$((found+1))
  grep -q '^---$' "$skill" && pass "frontmatter marker: $skill" || fail "missing frontmatter: $skill"
  grep -q '^name:' "$skill" && pass "name: $skill" || fail "missing name: $skill"
  grep -q '^description:' "$skill" && pass "description: $skill" || fail "missing description: $skill"
done
[ "$found" -gt 0 ] && pass "skills present" || fail "no skills found"

if grep -RInE --exclude=validate.sh '(sk-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9_]{20,}|gho_[A-Za-z0-9_]{20,}|AIza[0-9A-Za-z_-]{20,}|[0-9]{8,}:[A-Za-z0-9_-]{30,}|BEGIN (RSA |OPENSSH |EC )?PRIVATE KEY)' . --exclude-dir=.git; then
  fail "possible secret or private reference detected"
else
  pass "secret/private-reference scan"
fi

exit "$status"
