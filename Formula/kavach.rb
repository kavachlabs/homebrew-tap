class Kavach < Formula
  desc "Deterministic record, replay, and variant fix verification for stateful services"
  homepage "https://www.thekavachlabs.com"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.2.1/kavach_0.2.1_darwin_arm64.tar.gz"
      sha256 "64a163dc52d8caa3f6528668b157be715d5401563dbd81189f1a95e1574a4585"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.2.1/kavach_0.2.1_darwin_amd64.tar.gz"
      sha256 "a6a39c57f318252b3c04d6179b3c6b5a64361344eff052b9b315a6f8c2051f76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.2.1/kavach_0.2.1_linux_arm64.tar.gz"
      sha256 "7072fd347119cd27f68f7187adeeab2786aaebd1ba5460887da3dfd54bd0e15c"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.2.1/kavach_0.2.1_linux_amd64.tar.gz"
      sha256 "75b1dca346e4fa8826b79d21e4e3fcb7a6b3d930bc9efcc6f581669fff2beaeb"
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
