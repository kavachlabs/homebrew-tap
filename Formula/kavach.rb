class Kavach < Formula
  desc "Deterministic record, replay, and variant fix verification for stateful services"
  homepage "https://www.thekavachlabs.com"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.4.0/kavach_0.4.0_darwin_arm64.tar.gz"
      sha256 "734ed0ed0993bd5e61e3edd9a2336bc87c3dfd113f1bef51005199666d67c331"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.4.0/kavach_0.4.0_darwin_amd64.tar.gz"
      sha256 "31476c0175e7b752a2fc52c34b8b74901a3ec0c2d304155da141a750026ce1b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.4.0/kavach_0.4.0_linux_arm64.tar.gz"
      sha256 "d33c36566dd59503c1b72af5543e559ed96f924bffbce8003473913b22c5b1ea"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.4.0/kavach_0.4.0_linux_amd64.tar.gz"
      sha256 "70bf6ae797668f8e35a46a19332cd242b1857e0b5aa4f22985e971c53889aff5"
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
