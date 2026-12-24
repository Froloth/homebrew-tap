class Hyperbuild < Formula
  desc "Distributed LLVM CAS, cold-build RBE, actool/ibtool caching, and multi-IDE/Agent Xcode build engine"
  homepage "https://froloth.github.io/HyperSwiftBuild/"
  url "https://github.com/Froloth/HyperSwiftBuild/releases/download/v0.5.2/hyperbuild-0.5.2-macos-arm64.tar.gz"
  sha256 "26122fde16f756f9cbb33f5d16cb558d3ae2999f462b578f224a79272fc52a73"
  license "Apache-2.0"
  head "https://github.com/Froloth/HyperSwiftBuild.git", branch: "main"

  depends_on arch: :arm64
  depends_on :macos

  def install
    if build.head?
      system "swift", "build", "--disable-sandbox", "-c", "release"
      bin_path = Utils.safe_popen_read("swift", "build", "--disable-sandbox", "-c", "release", "--show-bin-path").strip
      bin.install "#{bin_path}/hyperbuild"
      bin.install "#{bin_path}/hyperbuild-actool"
      bin.install "#{bin_path}/hyperbuild-ibtool"
      bin.install "#{bin_path}/hyperbuild-swb-service"
    else
      bin.install "bin/hyperbuild"
      bin.install "bin/hyperbuild-actool"
      bin.install "bin/hyperbuild-ibtool"
      bin.install "bin/hyperbuild-swb-service"
    end
  end

  test do
    assert_match "hyperbuild 0.5.2", shell_output("#{bin}/hyperbuild version")
  end
end
