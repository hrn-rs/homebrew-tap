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
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.3/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "8e553395830bf1486c04c407463140fdd049a5da579ef4cbe582a8c5f0985c5c"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.3/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "8e553395830bf1486c04c407463140fdd049a5da579ef4cbe582a8c5f0985c5c"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.3/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7eafd3bd857c83fb6eb4c9bf85cb2b546fccbc881d52ef9e80258b407f50e28"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.3/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7eafd3bd857c83fb6eb4c9bf85cb2b546fccbc881d52ef9e80258b407f50e28"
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
