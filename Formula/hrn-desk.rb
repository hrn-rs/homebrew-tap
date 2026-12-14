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
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.6/hrn-desk-aarch64-apple-darwin.tar.gz"
      sha256 "7b7a7027e89e2c3b7bd3acc49935e37adb1555b006cb62592aeed99ecd3ee31b"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.6/hrn-desk-aarch64-apple-darwin.tar.gz"
      sha256 "7b7a7027e89e2c3b7bd3acc49935e37adb1555b006cb62592aeed99ecd3ee31b"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.6/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fa22584413d7c7a7eca3c1d8200b699d6c8a419ed873c4d4cc21d182aa13479"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.6/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fa22584413d7c7a7eca3c1d8200b699d6c8a419ed873c4d4cc21d182aa13479"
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
