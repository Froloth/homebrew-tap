class Hyperbuild < Formula
  desc "Distributed LLVM CAS, actool/ibtool caching, and multi-tenant Xcode build engine"
  homepage "https://froloth.github.io/HyperSwiftBuild/"
  url "https://github.com/Froloth/HyperSwiftBuild/releases/download/v0.3.0/hyperbuild-0.3.0-macos-arm64.tar.gz"
  sha256 "659e78062edd1ce30b4537d81653016d8a1ad83f32d70f11942f69c17ac9464f"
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
    else
      bin.install "bin/hyperbuild"
      bin.install "bin/hyperbuild-actool"
      bin.install "bin/hyperbuild-ibtool"
    end
  end

  test do
    assert_match "hyperbuild 0.3.0", shell_output("#{bin}/hyperbuild version")
  end
end
