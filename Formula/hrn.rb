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
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.6/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "2582b9da7b61ec606887d4a23001ea0cf1362802815a0b6003c8a7382d90dbde"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.6/hrn-aarch64-apple-darwin.tar.gz"
      sha256 "2582b9da7b61ec606887d4a23001ea0cf1362802815a0b6003c8a7382d90dbde"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.6/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84fa3352788851ea937ede79e26459ed6a727f699821eb8a78965081b9d09928"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn/releases/download/v0.1.6/hrn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84fa3352788851ea937ede79e26459ed6a727f699821eb8a78965081b9d09928"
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
