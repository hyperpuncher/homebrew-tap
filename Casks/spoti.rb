cask "spoti" do
  version "0.10.0"
  sha256 "6509af7d1573c357d1dca24629d28f0c64e93bd71709f49fe9be6c2a97f6352a"

  url "https://github.com/hyperpuncher/spoti/releases/download/v#{version}/spoti-macos-arm64.tar.zst"
  name "spoti"
  desc "Lightweight native Spotify client"
  homepage "https://github.com/hyperpuncher/spoti"

  depends_on arch: :arm64
  depends_on macos: :tahoe
  depends_on formula: "curl"
  depends_on formula: "sdl3"
  depends_on formula: "sdl3_image"

  app "spoti.app"
end
