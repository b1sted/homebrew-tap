class Textfetch < Formula
  desc "Minimal, fast system information tool for UNIX systems"
  homepage "https://github.com/b1sted/textfetch"
  url "https://github.com/b1sted/textfetch/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "caa95f4d9c2c1acaee8731ce1b2a82f89855a9203dc115cedd8a9760381d3d2c"
  license "MIT"

  def install
    system "make", "VERSION=#{version}"
    bin.install "build/bin/textfetch"
  end

  test do
    assert_match "textfetch v#{version}", shell_output("#{bin}/textfetch -V")

    output = shell_output(bin/"textfetch")
    assert_match "OS: ", output
    assert_match "Kernel: ", output
  end
end
