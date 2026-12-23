class Yoink < Formula
  desc "url > md"
  homepage "https://github.com/hyperpuncher/yoink"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-macos-arm64.tar.zst"
      sha256 "15c955d1c0bef2ae5beae3ecf76fd119468e42cce678a1d806f2faff3c044020"
    end
  end

  on_linux do
    depends_on "curl"
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-arm64.tar.zst"
      sha256 "7eb8060bfb179e6d5a2181e5eec4a232a23a74eb556df6a1053610f42dd3ba9b"
    end
    on_intel do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-x64.tar.zst"
      sha256 "e0d1989e2d70909a954e89ad359260bd3af5b280d4249c566e0c82c69d8408d5"
    end
  end

  def install
    bin.install "yoink"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/yoink --help")
  end
end
