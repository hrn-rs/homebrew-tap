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
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.2/hrn-desk-aarch64-apple-darwin.tar.gz"
      sha256 "ee244022c51cdd78a06f0b268d8d09e2cfc0fa40df5bacc0fd80aacee0fe4867"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.2/hrn-desk-aarch64-apple-darwin.tar.gz"
      sha256 "ee244022c51cdd78a06f0b268d8d09e2cfc0fa40df5bacc0fd80aacee0fe4867"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.2/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc6faa7bc0d7927ede7886ada2d5e3407610d9fee83fa74ff057f5746787dd48"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.2/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc6faa7bc0d7927ede7886ada2d5e3407610d9fee83fa74ff057f5746787dd48"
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
