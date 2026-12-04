# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.3.1. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  # The macOS binary is the formula's own URL, so every platform reads one. An Intel Mac then stops at the arm64
  # requirement below with a clear message, instead of "formula requires at least a URL".
  url "https://github.com/witnyx/witnyx/releases/download/v0.3.1/witnyx-macos-arm64"
  sha256 "f4fb7e9f020c5862f20a899a52adb1ccd0d6800e598f777baf21cec8cb57dadd"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.3.1/witnyx-linux-x64"
      sha256 "0233284f2ed1f22b8876b07be1fcf9ce565287a080e46842f38fbafcfc4746f9"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.3.1/witnyx-linux-arm64"
      sha256 "2e02259a9bbb5ab6825a3883f9df8225a9a1b23765df9db0cadc206aaa5c37a2"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.3.1/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.3.1/NOTICE"
    sha256 "01736a75e816288212c047ba7328a026f433cf7074698cf401fa1e3234acf8cb"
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
