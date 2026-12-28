cask "aorta" do
  version "0.1.1"
  sha256 "f954969e31599b976576fb45882d459fc060e0b1ea0f156974fd947b03eb68a7"

  url "https://github.com/aarushvan/Aorta/releases/download/v#{version}/Aorta-#{version}-macos-arm64-unsigned.dmg"
  name "Aorta"
  desc "Native code editor written in Blood with VS Code shortcuts, themes, and settings"
  homepage "https://github.com/aarushvan/Aorta"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Aorta.app"
  binary "#{appdir}/Aorta.app/Contents/MacOS/aorta"

  zap trash: [
    "~/Library/Application Support/Aorta",
    "~/Library/Caches/com.aorta.editor",
    "~/Library/Preferences/com.aorta.editor.plist",
  ]
end
