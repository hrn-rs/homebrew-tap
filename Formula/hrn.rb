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
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.1/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "4c72ab0d5cdf05c45765c5337c325d203d03af1b0b08c444bea46acadf5a047e"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.1/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "4c72ab0d5cdf05c45765c5337c325d203d03af1b0b08c444bea46acadf5a047e"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.1/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c7484d081f0372bf2e03e7589b72087e10ce17231db6fff48a9c90966b0f038"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.1/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c7484d081f0372bf2e03e7589b72087e10ce17231db6fff48a9c90966b0f038"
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
