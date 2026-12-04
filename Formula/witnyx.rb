# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.4.0. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  # The macOS binary is the formula's own URL, so every platform reads one. An Intel Mac then stops at the arm64
  # requirement below with a clear message, instead of "formula requires at least a URL".
  url "https://github.com/witnyx/witnyx/releases/download/v0.4.0/witnyx-macos-arm64"
  sha256 "d516547fc49b5b6e1c091c54f9076c53447f93d2578b0af2dc7b12ff01f0c452"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.4.0/witnyx-linux-x64"
      sha256 "77b6dbed293345af181a5384f271c361af50edc9d2147eaf73c3b02281d7f41e"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.4.0/witnyx-linux-arm64"
      sha256 "69a5b7467a9ebe79c74bb6f48ba12d4fcd0218affca27550982ec73bb3f28493"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.4.0/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.4.0/NOTICE"
    sha256 "02c6f1dae513903181ad05453f5b9a3c3ce933b1051ba2cb96af3708b8ac7d7a"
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
