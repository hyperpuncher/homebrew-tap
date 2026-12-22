class Yoink < Formula
  desc "url > md"
  homepage "https://github.com/hyperpuncher/yoink"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-macos-arm64.tar.zst"
      sha256 "ecd99c5d604c93ca3b2ffc36f0427f4c4721f26a206f8537cdc260f35726a348"
    end
  end

  on_linux do
    depends_on "curl"
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-arm64.tar.zst"
      sha256 "b74432a0a620bc6a1b2e22626c63356709197239a97c0c5d9a3e547f356028c6"
    end
    on_intel do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-x64.tar.zst"
      sha256 "c49d0b56c5d6b00e05b7e5375a7a8bbc8d3570f2a7242eeb5e0afdfda6325477"
    end
  end

  def install
    bin.install "yoink"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/yoink --help")
  end
end
