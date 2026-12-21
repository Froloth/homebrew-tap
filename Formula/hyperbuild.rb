class Hyperbuild < Formula
  desc "Distributed LLVM CAS, actool/ibtool caching, and multi-tenant Xcode build engine"
  homepage "https://froloth.github.io/HyperSwiftBuild/"
  url "https://github.com/Froloth/HyperSwiftBuild/releases/download/v0.2.0/hyperbuild-0.2.0-macos-arm64.tar.gz"
  sha256 "5efb09c10a5632f7633b0c1823eb9f2c04a1f84a84e0d5dc275178fe8af87449"
  license "GPL-3.0-only"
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
    else
      bin.install "bin/hyperbuild"
      bin.install "bin/hyperbuild-actool"
      bin.install "bin/hyperbuild-ibtool"
    end
  end

  test do
    assert_match "hyperbuild 0.2.0", shell_output("#{bin}/hyperbuild version")
  end
end
