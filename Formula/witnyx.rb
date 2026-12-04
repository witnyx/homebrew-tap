# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.3.0. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.3.0/witnyx-macos-arm64"
      sha256 "cd9924a2bda9b20fdb04e4b9722f2bccebfe02843dde379a2972343260fc1b8e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.3.0/witnyx-linux-x64"
      sha256 "3efea0bd9c699e967002de2579468b44f1c2cb87d1065821bdb5df374e1035a3"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.3.0/witnyx-linux-arm64"
      sha256 "f9d8708abfae96e339ccfceaa7d306d14e0f8c8b22081faf9ff2aaa75de47963"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.3.0/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.3.0/NOTICE"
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
