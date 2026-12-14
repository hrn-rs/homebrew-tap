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
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.4/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "a8388eeca26a8bd864983b85ac92dbb99dfba9bf18cd11fc3f6c1cf83d81b2d8"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.4/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "a8388eeca26a8bd864983b85ac92dbb99dfba9bf18cd11fc3f6c1cf83d81b2d8"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.4/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f481ea98e452c1362583511165371ece06adf21cc46be317aa27ced5b925feda"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.4/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f481ea98e452c1362583511165371ece06adf21cc46be317aa27ced5b925feda"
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
