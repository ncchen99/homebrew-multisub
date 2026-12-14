cask "multisub" do
  version "1.3.3"
  sha256 "7984b3d9b8bcf6312e4371c5eb3012fc1beb36f842d4571b4f6d412365705ed0"

  url "https://github.com/ncchen99/Multisub/releases/download/v#{version}/MultiSub-#{version}.dmg"
  name "MultiSub"
  desc "Dual-language Netflix subtitles in Safari"
  homepage "https://github.com/ncchen99/Multisub"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "MultiSub.app"

  zap trash: [
    "~/Library/Application Scripts/com.ncchen.multisub",
    "~/Library/Application Scripts/com.ncchen.multisub.Extension",
    "~/Library/Application Scripts/V7H59QAJPL.com.ncchen.multisub",
    "~/Library/Containers/com.ncchen.multisub",
    "~/Library/Containers/com.ncchen.multisub.Extension",
    "~/Library/Group Containers/V7H59QAJPL.com.ncchen.multisub",
  ]

  caveats <<~EOS
    Open MultiSub once, then enable it in Safari › Settings › Extensions.
  EOS
end
