class Hrn < Formula
  desc "Multi-agent terminal multiplexer and modular Rust coding harness"
  homepage "https://github.com/hrn-rs/hrn"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Release archives exist for aarch64-apple-darwin and x86_64-unknown-linux-gnu only.
  # The other two combinations reuse those urls and are refused by depends_on arch.
  on_macos do
    on_arm do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.7/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "c2881e8b8a6baffd96d090c6253b1e319cf7d71f3d4484e42370244e6f0d2e9c"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.7/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "c2881e8b8a6baffd96d090c6253b1e319cf7d71f3d4484e42370244e6f0d2e9c"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.7/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "095c2be81d6ec331785a9039fa0ab9e36bc020e118d7cae0241531ba69578d55"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.7/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "095c2be81d6ec331785a9039fa0ab9e36bc020e118d7cae0241531ba69578d55"
    end

    depends_on arch: :x86_64
  end

  def install
    bin.install "hrn", "hrn-ast"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hrn --version")
    assert_predicate bin/"hrn-ast", :executable?
  end
end
