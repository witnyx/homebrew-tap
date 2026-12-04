#!/usr/bin/env bash
# Tests scripts/render-formula.sh against the fixture SHA256SUMS and the golden formula:
#   bash test/render-formula.test.sh
# After an intended change to the formula, write the golden file again and read the diff:
#   bash scripts/render-formula.sh 9.8.7 test/fixtures/SHA256SUMS > test/fixtures/witnyx.rb.golden
set -uo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
failures=0

check() {
  if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1"; printf '  expected: %s\n  actual:   %s\n' "$2" "$3"; failures=$((failures + 1)); fi
}

if diff -u "$root/test/fixtures/witnyx.rb.golden" <(bash "$root/scripts/render-formula.sh" 9.8.7 "$root/test/fixtures/SHA256SUMS"); then
  echo "ok   the formula matches the golden file"
else
  echo "FAIL the formula differs from test/fixtures/witnyx.rb.golden"
  failures=$((failures + 1))
fi

if command -v ruby >/dev/null 2>&1; then
  check 'the formula is valid Ruby' 'Syntax OK' \
    "$(bash "$root/scripts/render-formula.sh" 9.8.7 "$root/test/fixtures/SHA256SUMS" | ruby -c 2>&1)"
fi

# Every platform must find a URL: Homebrew stops an Intel Mac with "formula requires at least a URL" otherwise,
# before it can say that the formula needs Apple silicon.
check 'the formula has a URL outside any platform block' '1' \
  "$(bash "$root/scripts/render-formula.sh" 9.8.7 "$root/test/fixtures/SHA256SUMS" | grep -c '^  url ')"

check 'a pre-release version is refused' 'render-formula: 1.0.0-rc.1 is not a plain X.Y.Z version' \
  "$(bash "$root/scripts/render-formula.sh" 1.0.0-rc.1 "$root/test/fixtures/SHA256SUMS" 2>&1)"

missing=$(mktemp)
grep -v 'witnyx-linux-arm64' "$root/test/fixtures/SHA256SUMS" > "$missing"
check 'a missing asset is refused' "render-formula: $missing has no single SHA-256 for witnyx-linux-arm64" \
  "$(bash "$root/scripts/render-formula.sh" 9.8.7 "$missing" 2>&1)"
rm -f "$missing"

if [ "$failures" -gt 0 ]; then
  echo "render-formula.test: $failures failed"
  exit 1
fi
echo "render-formula.test: all passed"
