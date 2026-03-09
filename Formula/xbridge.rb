class Xbridge < Formula
  desc "Zero-config build proxy for Mac mini"
  homepage "https://github.com/xydac/xbridge"
  url "https://github.com/xydac/xbridge/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "373324f5be8d3e7cbbd14c3623e0dd52dd32f961f4fbbb4ad38907dc0a20c1c0"
  license "MIT"
  head "https://github.com/xydac/xbridge.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/xbridge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/xbridge --version")
  end
end
