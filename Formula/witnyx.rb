# Written by scripts/render-formula.sh from the SHA256SUMS of Witnyx 0.2.0. Do not edit by hand.
class Witnyx < Formula
  desc "Release security check for SBOMs: exploited vulnerabilities and end of life"
  homepage "https://witnyx.dev"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.2.0/witnyx-macos-arm64"
      sha256 "e87a44eeff1524805ea31d5ff232380c75d561f5d5efefb0f0ccc463aedad104"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/witnyx/witnyx/releases/download/v0.2.0/witnyx-linux-x64"
      sha256 "304b35aa75b7c1b28ad207f0cb2c13177eeef111937da6d88f0512e5a9a7a29c"
    end
    on_arm do
      url "https://github.com/witnyx/witnyx/releases/download/v0.2.0/witnyx-linux-arm64"
      sha256 "c18084301f52363e3820071bca939bd45ee672c99b7b78252a6045f46c3996b8"
    end
  end

  resource "license" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.2.0/LICENSE"
    sha256 "cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30"
  end

  resource "notice" do
    url "https://github.com/witnyx/witnyx/releases/download/v0.2.0/NOTICE"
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
