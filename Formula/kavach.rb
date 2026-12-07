class Kavach < Formula
  desc "Deterministic record, replay, and variant fix verification for stateful services"
  homepage "https://www.thekavachlabs.com"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.7.0/kavach_0.7.0_darwin_arm64.tar.gz"
      sha256 "9e3563519a750eaa5afceec4105280f81b481e29a69de9b522ab4632fd7a325d"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.7.0/kavach_0.7.0_darwin_amd64.tar.gz"
      sha256 "39338e83f021e82e7d76aec5c9aa9356fce121a08087d402e0f8b0b7764ebb7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.7.0/kavach_0.7.0_linux_arm64.tar.gz"
      sha256 "74c5d3daf85da0eb5d1f0aa0bad96910a3a17a6933b644470a6f9283a6bd094c"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.7.0/kavach_0.7.0_linux_amd64.tar.gz"
      sha256 "97cb9f4388c2258a6e211e402604c94150634f1dcdf46c9a68520d7a7f395d8d"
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
