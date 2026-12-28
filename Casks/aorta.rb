cask "aorta" do
  version "0.1.0"
  sha256 "04d39e3648fbf567f63ff5fa066dc568092f00bfe2f89185d6388acf3ff31600"

  url "https://github.com/aarushvan/Aorta/releases/download/v#{version}/Aorta-#{version}-macos-arm64-unsigned.dmg",
      verified: "github.com/aarushvan/Aorta/"
  name "Aorta"
  desc "Native code editor written in Blood with VS Code shortcuts, themes, and settings"
  homepage "https://github.com/aarushvan/Aorta"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Aorta.app"
  binary "#{appdir}/Aorta.app/Contents/MacOS/aorta"

  zap trash: [
    "~/Library/Application Support/Aorta",
    "~/Library/Caches/com.aorta.editor",
    "~/Library/Preferences/com.aorta.editor.plist",
  ]
end
