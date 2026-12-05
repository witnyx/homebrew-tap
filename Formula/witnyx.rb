# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.5.0. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  # The macOS binary is the formula's own URL, so every platform reads one. An Intel Mac then stops at the arm64
  # requirement below with a clear message, instead of "formula requires at least a URL".
  url "https://github.com/witnyx/witnyx/releases/download/v0.5.0/witnyx-macos-arm64"
  sha256 "38302b22c7f39c5d2a6ad096337acbc418423f730cbc508666f816313e07b66f"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.5.0/witnyx-linux-x64"
      sha256 "2f8426bd71771981a557d3e4a2e8f7bcb96af9a253dcdc008b4eb04c23d7d601"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.5.0/witnyx-linux-arm64"
      sha256 "d0f16630035c129e8df68f894d5d56878639a332cf65815c80136b0d24f83dca"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.5.0/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.5.0/NOTICE"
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
