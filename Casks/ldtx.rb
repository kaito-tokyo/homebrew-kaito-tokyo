cask "ldtx" do
  version "0.2.31"
  sha256 "c0a6d6fabb6777c1ab68cea664a97c081d1612d3239b0fb8b0728fb183506697"

  url "https://github.com/kaito-tokyo/LDTX/releases/download/v#{version}/LDTX-v#{version}.dmg"
  name "LDTX"
  desc "Lightweight definitive stream transmitter"
  homepage "https://github.com/kaito-tokyo/LDTX"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "LDTX.app"

  zap trash: [
    "~/Library/Application Scripts/tokyo.kaito.ldtx.*",
    "~/Library/Containers/tokyo.kaito.ldtx.*",
  ]
end
