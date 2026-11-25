class Kavach < Formula
  desc "Deterministic record, replay, and variant fix verification for stateful services"
  homepage "https://www.thekavachlabs.com"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.3.0/kavach_0.3.0_darwin_arm64.tar.gz"
      sha256 "81100f6605138e873685a4d34799cd608013926733793a4947dee33a8665a8bd"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.3.0/kavach_0.3.0_darwin_amd64.tar.gz"
      sha256 "1d4a87a5355d7c8a7f42741a9e811644f8104575739084c09eb2580fdcf97f38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.3.0/kavach_0.3.0_linux_arm64.tar.gz"
      sha256 "db59c79c01ea2511b3c619c0cee31207bee0942fa446d04d7eb6e63fc589a1e3"
    end

    on_intel do
      url "https://github.com/kavachlabs/kavach/releases/download/v0.3.0/kavach_0.3.0_linux_amd64.tar.gz"
      sha256 "27df336893e0b08e31a49e7dc2c976844aa23070e914ff9b64f5630438488b96"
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
