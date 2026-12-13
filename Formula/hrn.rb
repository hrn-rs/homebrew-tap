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
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.2/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "8e554f20dcc910bb25e618143d03105488560d5064dc5e0dfef2a8983fdb916f"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.2/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "8e554f20dcc910bb25e618143d03105488560d5064dc5e0dfef2a8983fdb916f"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.2/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef82805497a703f7ba585f573119398d86e4cf40ffa46166728380348bccee00"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.2/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef82805497a703f7ba585f573119398d86e4cf40ffa46166728380348bccee00"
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
