# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.4.2. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  # The macOS binary is the formula's own URL, so every platform reads one. An Intel Mac then stops at the arm64
  # requirement below with a clear message, instead of "formula requires at least a URL".
  url "https://github.com/witnyx/witnyx/releases/download/v0.4.2/witnyx-macos-arm64"
  sha256 "7e2a5bacc5d6ba5461f305eaafa4cb2e51cc06f10a61ff52883c482567644b81"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.4.2/witnyx-linux-x64"
      sha256 "4a80a0ca4c30ffe28f0202477b27e40ef1c8294a4fd68167b7ab77d9ed0f4ed8"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.4.2/witnyx-linux-arm64"
      sha256 "b1a1f3f6a08cb1131d1ef5b010e6acb5c259c435d5d020ec0205c073b18ca272"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.4.2/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.4.2/NOTICE"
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
