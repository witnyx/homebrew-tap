# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.1.0. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.1.0/witnyx-macos-arm64"
      sha256 "b805e41b47db1e8f15cfd824171d128b2cc8f1a36670aa7786a45a0bfa8a4de6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.1.0/witnyx-linux-x64"
      sha256 "f6ce9f7e98664f5fcc983227ba1205aa3ea3740ebc002e1fec5b593a9550504c"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.1.0/witnyx-linux-arm64"
      sha256 "a0d34ac4a7a8a74ca50c155281e398b56a68191a3ad718feae81c4fe36a9a274"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.1.0/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.1.0/NOTICE"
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
