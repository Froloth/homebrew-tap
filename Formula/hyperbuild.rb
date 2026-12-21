class Hyperbuild < Formula
  desc "Distributed LLVM CAS and Asset Catalog caching engine for Xcode builds"
  homepage "https://froloth.github.io/HyperSwiftBuild/"
  url "https://github.com/Froloth/HyperSwiftBuild/releases/download/v0.1.0/hyperbuild-0.1.0-macos-arm64.tar.gz"
  sha256 "00d6d38af72678a2c02f3f37be7629fd15f80cb32725104a7ddf8507b665da98"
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
    else
      bin.install "bin/hyperbuild"
      bin.install "bin/hyperbuild-actool"
    end
  end

  test do
    assert_match "hyperbuild 0.1.0", shell_output("#{bin}/hyperbuild version")
  end
end
