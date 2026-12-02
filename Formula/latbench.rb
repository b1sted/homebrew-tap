class Latbench < Formula
  desc "CPU, cache, TLB, DRAM, and OS latency microbenchmarks"
  homepage "https://github.com/b1sted/latbench"
  url "https://github.com/b1sted/latbench/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "eaf34465b909ee6d45652a2f6f72267476f0c6f088730a187b071d5b31d291e5"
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
