class Kavach < Formula
  desc "Deterministic record, replay, and variant fix verification for stateful services"
  homepage "https://www.thekavachlabs.com"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.7.0/kavach_0.7.0_darwin_arm64.tar.gz"
      sha256 "7e1d2fbe7ada1352d50703696031b705077da8d58dcd2bf9f69a7b085419515b"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.7.0/kavach_0.7.0_darwin_amd64.tar.gz"
      sha256 "ff5d775184ecaaeb1c99c0ae6336bb87ac41de071149f4451372dc91ef0eae97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.7.0/kavach_0.7.0_linux_arm64.tar.gz"
      sha256 "7b910935cf7837c10cd277b19feb3327d27f165ba441b2a15cb54b87f592f68f"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.7.0/kavach_0.7.0_linux_amd64.tar.gz"
      sha256 "7a63a399ebce4bdbdcfa2e20a5e713572e112d15260a6f210a9eb6238cf37cd6"
    end
  end

  def install
    bin.install "kavach"
    bin.install "kavach-recorder"
    pkgshare.install "skills", "commands"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kavach version")
  end
end
