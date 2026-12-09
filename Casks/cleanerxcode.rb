cask "cleanerxcode" do
  version "1.1.2"
  sha256 "c1a8bfac67b7bcd06e75218342dd21cb6cd7a423feeffbb42c2d38f3007f89b2"

  url "https://cleanerxcode.adrianosouzacosta.com.br/CleanerXcode-#{version}.dmg"
  name "CleanerXcode"
  desc "Frees disk space used by Xcode caches, simulators and archives"
  homepage "https://cleanerxcode.adrianosouzacosta.com.br/"

  livecheck do
    url "https://cleanerxcode.adrianosouzacosta.com.br/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "CleanerXcode.app"

  zap trash: [
    "~/Library/Caches/com.didisouzacosta.CleanerXcode",
    "~/Library/HTTPStorages/com.didisouzacosta.CleanerXcode",
    "~/Library/HTTPStorages/didisouzacosta.CleanerXcode",
    "~/Library/Preferences/com.didisouzacosta.CleanerXcode.plist",
    "~/Library/Preferences/didisouzacosta.CleanerXcode.plist",
  ]
end
