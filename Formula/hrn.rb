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
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.5/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "e9fa37f4c17668f5fc1485b73602e8b7146ff52b0752b161d5546507eb802a14"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.5/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "e9fa37f4c17668f5fc1485b73602e8b7146ff52b0752b161d5546507eb802a14"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.5/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a57e6fdfca2b3176d66fe8fa640ad4872a7ffe684dc14d0ee331968b6f363805"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.5/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a57e6fdfca2b3176d66fe8fa640ad4872a7ffe684dc14d0ee331968b6f363805"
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
