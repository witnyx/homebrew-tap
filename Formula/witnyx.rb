# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.4.1. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  # The macOS binary is the formula's own URL, so every platform reads one. An Intel Mac then stops at the arm64
  # requirement below with a clear message, instead of "formula requires at least a URL".
  url "https://github.com/witnyx/witnyx/releases/download/v0.4.1/witnyx-macos-arm64"
  sha256 "6085ba7411454cc729e7be0c74d1f76293008e22a078e1850a42ea82ad4111f2"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.4.1/witnyx-linux-x64"
      sha256 "164ded38e7d20e1cb6ba5c354c3a71bb4c1a5352dc4e939e01749e914507ad61"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.4.1/witnyx-linux-arm64"
      sha256 "d4d66e0ee0d9b9fc9fb49b01998ec672e481c7ddad4365246691405410d4534d"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.4.1/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.4.1/NOTICE"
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
