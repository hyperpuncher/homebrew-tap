class Yoink < Formula
  desc "url > md cli"
  homepage "https://github.com/hyperpuncher/yoink"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-macos-arm64.tar.zst"
      sha256 "031f456832e6cb7a3c1d2edad263cd82a774883915a8008e8bd4961ffce999f0"
    end
  end

  on_linux do
    depends_on "curl"
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-arm64.tar.zst"
      sha256 "fc2be7045391c2250df8efd6890b57856aa85c1169f70b34f27f7a4dcb18d482"
    end
    on_intel do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-x64.tar.zst"
      sha256 "373f9df422e8e0d46201464ae1fa59da6f7be0ed5640c925bee93a38a83209ec"
    end
  end

  def install
    bin.install "yoink"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/yoink --help")
  end
end
