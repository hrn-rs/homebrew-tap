class HrnDesk < Formula
  desc "Native desktop client for the hrn agent daemon"
  homepage "https://github.com/hrn-rs/hrn-desk"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.1/hrn-desk-aarch64-apple-darwin.tar.gz"
    sha256 "60cae10244c5fe4262c1c440c74bb6824184b1caa7d124be50259b49f923a7fe"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.1/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "989e6351a8fe6f24eea30aae0f968144c1ea3aba9fa3395d270dd39121b3cb46"

    depends_on arch: :x86_64
    depends_on "libxcb"
    depends_on "libxkbcommon"
    depends_on "vulkan-loader"
    depends_on "wayland"
  end

  def install
    bin.install "hrn-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hrn-desk --version")
  end
end
