class Yoink < Formula
  desc "url > md"
  homepage "https://github.com/hyperpuncher/yoink"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-macos-arm64.tar.zst"
      sha256 "c0be5664fa80f28d097a05c0c7190d7889461aec887af83baa17b97b5a1ecdc7"
    end
  end

  on_linux do
    depends_on "curl"
    on_arm do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-arm64.tar.zst"
      sha256 "f679a5fcc8a1df5fdc750d6388cfeba86ae121209fefa9a4447f7741c5ad23e8"
    end
    on_intel do
      url "https://github.com/hyperpuncher/yoink/releases/download/v#{version}/yoink-linux-x64.tar.zst"
      sha256 "5d460579a5deabebdddaa43d2708760f0f29e40be2f8fef2e7af1aa478546549"
    end
  end

  def install
    bin.install "yoink"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/yoink --help")
  end
end
