class Xbridge < Formula
  desc "Zero-config build proxy for your Mac mini"
  homepage "https://github.com/xydac/xbridge"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xydac/xbridge/releases/download/v#{version}/xbridge_#{version}_darwin_arm64.tar.gz"
      sha256 "PLACEHOLDER"
    end

    on_intel do
      url "https://github.com/xydac/xbridge/releases/download/v#{version}/xbridge_#{version}_darwin_amd64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/xydac/xbridge/releases/download/v#{version}/xbridge_#{version}_linux_amd64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  # Build from source as fallback (and until first release is cut)
  head "https://github.com/xydac/xbridge.git", branch: "main"

  depends_on "go" => :build

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=head"), "./cmd/xbridge"
    else
      bin.install "xbridge"
    end
  end

  test do
    assert_match "zero-config build proxy", shell_output("#{bin}/xbridge --help")
  end
end
