#!/usr/bin/env bash
# Writes Formula/witnyx.rb for one Witnyx release from that release's SHA256SUMS (spec section 7, item 3).
#   scripts/render-formula.sh VERSION SHA256SUMS > Formula/witnyx.rb
# release.yml in witnyx/witnyx runs it when a release is published. Nobody edits the formula by hand.
set -euo pipefail

version=${1:?usage: render-formula.sh VERSION SHA256SUMS}
sums=${2:?usage: render-formula.sh VERSION SHA256SUMS}

if ! [[ "$version" =~ ^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ]]; then
  echo "render-formula: $version is not a plain X.Y.Z version" >&2
  exit 1
fi

# sum FILE: the SHA-256 that SHA256SUMS lists for FILE (sha256sum's text or binary form).
sum() {
  local found
  found=$(awk -v f="$1" '$2 == f || $2 == "*" f { print $1 }' "$sums")
  if ! [[ "$found" =~ ^[0-9a-f]{64}$ ]]; then
    echo "render-formula: $sums has no single SHA-256 for $1" >&2
    exit 1
  fi
  printf '%s' "$found"
}

base="https://github.com/witnyx/witnyx/releases/download/v$version"
macos_arm=$(sum witnyx-macos-arm64)
linux_x64=$(sum witnyx-linux-x64)
linux_arm=$(sum witnyx-linux-arm64)
license=$(sum LICENSE)
notice=$(sum NOTICE)

cat <<EOF
# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx $version. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  # The macOS binary is the formula's own URL, so every platform reads one. An Intel Mac then stops at the arm64
  # requirement below with a clear message, instead of "formula requires at least a URL".
  url "$base/witnyx-macos-arm64"
  sha256 "$macos_arm"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "$base/witnyx-linux-x64"
      sha256 "$linux_x64"
    end
    on_arm do
      url "$base/witnyx-linux-arm64"
      sha256 "$linux_arm"
    end
  end

  resource "license" do
    url "$base/LICENSE"
    sha256 "$license"
  end

  resource "notice" do
    url "$base/NOTICE"
    sha256 "$notice"
  end

  def install
    bin.install Dir["witnyx-*"].first => "witnyx"
    resource("license").stage { prefix.install "LICENSE" }
    resource("notice").stage { prefix.install "NOTICE" }
  end

  test do
    assert_match "witnyx #{version}", shell_output("#{bin}/witnyx version --cache-dir #{testpath}/cache")
    assert_match "https://witnyx.dev/schemas/report/v1.json", shell_output("#{bin}/witnyx schema report")
  end
end
EOF
