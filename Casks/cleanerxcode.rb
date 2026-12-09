cask "cleanerxcode" do
  version "1.1.1"
  sha256 "d0f77b41b1e7a8daaa95c57ffdc05e916ef67830f06c53c8d22060ef86568242"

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
