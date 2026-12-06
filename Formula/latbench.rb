class Latbench < Formula
  desc "CPU, cache, TLB, DRAM, and OS latency microbenchmarks"
  homepage "https://github.com/b1sted/latbench"
  url "https://github.com/b1sted/latbench/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "ddb6762a1992cc177168f50f619fbefb762bfcb16600d82eb92b9f88ac3c2d0c"
  license "GPL-3.0"

  def install
    system "make", "VERSION=#{version}"
    bin.install "build/bin/latbench"
  end

  test do
    assert_match "latbench v#{version}", shell_output("#{bin}/latbench -V")

    output = shell_output(bin/"latbench sys info")
    assert_match "Architecture", output
    assert_match "Page size", output
  end
end
