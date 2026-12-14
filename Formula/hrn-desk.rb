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
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.4/hrn-desk-aarch64-apple-darwin.tar.gz"
      sha256 "bc00c728e2d829b92e02f620875d49ca10f4ded1be9fb58abc01000b51a18b6f"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.4/hrn-desk-aarch64-apple-darwin.tar.gz"
      sha256 "bc00c728e2d829b92e02f620875d49ca10f4ded1be9fb58abc01000b51a18b6f"
    end

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.4/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d1881aad73359865b061974253022da010c6c890295ae428541795d7ffc3125"
    end
    on_intel do
      url "https://github.com/hrn-rs/hrn-desk/releases/download/v0.1.4/hrn-desk-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d1881aad73359865b061974253022da010c6c890295ae428541795d7ffc3125"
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
