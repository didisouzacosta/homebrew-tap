cask "cleanerxcode" do
  version "1.0.4"
  sha256 "a5317da19e06a8e32820b44e47002fcc2191529ab3b1200a7330c6161ed0b7f1"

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
