cask "ldtx" do
  version "0.2.18"
  sha256 "a5fbb1e81ca337f720e6cf721bf6d7bfe9e90b072238732b83d10bb5f7a99911"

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
