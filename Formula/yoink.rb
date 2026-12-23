class Yoink < Formula
  desc "url > md"
  homepage "https://github.com/hyperpuncher/yoink"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-macos-arm64.tar.zst"
      sha256 "0ef92d51fb7ff9135ddf04ebc11a448bbfd1046f8ce1476439e87d12f6504b69"
    end
  end

  on_linux do
    depends_on "curl"
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-arm64.tar.zst"
      sha256 "ed04bce4612d362977534d4c8e943abd9fe3aa25e73cbf9a0dce24ecdd67fa36"
    end
    on_intel do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-x64.tar.zst"
      sha256 "d183de76d96282d39433c3702f1ea1f0a7d98ad128121fffbbf100ae492ba63c"
    end
  end

  def install
    bin.install "yoink"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/yoink --help")
  end
end
