class HrnDesk < Formula
  desc "Native desktop client for the hrn agent daemon"
  homepage "https://github.com/hrn-rs/hrn-desk"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Release archives exist for aarch64-apple-darwin and x86_64-unknown-linux-gnu only.
  # The other two combinations reuse those urls and are refused by depends_on arch.
  on_macos do
    on_arm do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.7/hrn-desk-aarch64-apple-darwin.tar.gz"
      sha256 "8b858dfb3b87b6471f2a9b449cbe9e01d3c983c35840c2a009b5d5b72cb45258"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.7/hrn-desk-aarch64-apple-darwin.tar.gz"
      sha256 "8b858dfb3b87b6471f2a9b449cbe9e01d3c983c35840c2a009b5d5b72cb45258"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.7/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d9b5ad2449ba40d6a4d316687a281c119ba045e66bc4c270fb711a9e8dee018"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.7/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d9b5ad2449ba40d6a4d316687a281c119ba045e66bc4c270fb711a9e8dee018"
    end

    depends_on "patchelf" => :build
    depends_on arch: :x86_64
    depends_on "libxcb"
    depends_on "libxkbcommon"
    depends_on "vulkan-loader"
    depends_on "wayland"
  end

  def install
    if OS.linux?
      # The prebuilt binary looks for libxkbcommon/libxcb/vulkan in system paths only.
      system "patchelf", "--set-rpath", HOMEBREW_PREFIX/"lib", "hrn-desk"
    end
    bin.install "hrn-desk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hrn-desk --version")
  end
end
