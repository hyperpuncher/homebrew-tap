class Yoink < Formula
  desc "url > md"
  homepage "https://github.com/hyperpuncher/yoink"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-macos-arm64.tar.zst"
      sha256 "a93de918f2e534c414671d0893f66292b71079520b5a55ab9c7ba4d52bf13272"
    end
  end

  on_linux do
    depends_on "curl"
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-arm64.tar.zst"
      sha256 "06adac6a74fd685edde9c61bb30fc5845f53c024e791706512d13fd3ef010f84"
    end
    on_intel do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-x64.tar.zst"
      sha256 "95a0b5005e99f1628646d4b4949934b3ede18643a2dd9a569dd99e12f6f841e7"
    end
  end

  def install
    bin.install "yoink"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/yoink --help")
  end
end
