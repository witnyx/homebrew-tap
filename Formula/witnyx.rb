# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.6.1. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  # The macOS binary is the formula's own URL, so every platform reads one. An Intel Mac then stops at the arm64
  # requirement below with a clear message, instead of "formula requires at least a URL".
  url "https://github.com/witnyx/witnyx/releases/download/v0.6.1/witnyx-macos-arm64"
  sha256 "76e86010679270c6767defdc7b8c9da0d4b8b439e5261e1c2b1876b0eb4657c9"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.6.1/witnyx-linux-x64"
      sha256 "3c6f2f1b34edf0857a993734119643b7ee0591176ea84f151e0115e05aff94bb"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.6.1/witnyx-linux-arm64"
      sha256 "e6347df8918a94ff2c7335ad31171b83d08daf3475cdea90ef9d382623021fbe"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.6.1/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.6.1/NOTICE"
    sha256 "eac5d9308e2e6efb888b376daec800d0870645a87c14841a200deb5affa75586"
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
