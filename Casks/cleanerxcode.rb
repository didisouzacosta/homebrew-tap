cask "cleanerxcode" do
  version "1.1.0"
  sha256 "714d7538aefb28c75c8a0222379eb2dcbf64712fdd26fceabcd66d43f17be930"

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
