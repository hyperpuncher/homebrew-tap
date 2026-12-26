cask "spoti" do
  version "0.16.0"
  sha256 "6759c1f861e45b5048f9318ad753e2d3ca6acca7bf8f979a90ca570730fb1e2e"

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
