cask "aorta" do
  arch arm: "arm64"

  version "0.1.0"
  sha256 "__AORTA_MAC_DMG_SHA256__"

  url "https://github.com/aarushvan/Aorta/releases/download/v#{version}/Aorta-#{version}-macos-#{arch}.dmg",
      verified: "github.com/aarushvan/Aorta/"
  name "Aorta"
  desc "Native code editor written in Blood with VS Code shortcuts, themes, and settings"
  homepage "https://github.com/aarushvan/Aorta"

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Aorta.app"
  binary "#{appdir}/Aorta.app/Contents/MacOS/aorta"

  # Only clear quarantine on ad-hoc / unnotarized preview builds; leave
  # properly signed and notarized releases intact for Gatekeeper.
  postflight do
    app_path = "#{appdir}/Aorta.app"
    signed_ok = system("/usr/bin/codesign", "--verify", "--deep", "--strict", app_path,
                       out: File::NULL, err: File::NULL)
    spctl_ok = system("/usr/sbin/spctl", "--assess", "--type", "execute", app_path,
                      out: File::NULL, err: File::NULL)
    unless signed_ok && spctl_ok
      system_command "/usr/bin/xattr",
                     args: ["-cr", app_path],
                     sudo: false
    end
  end

  zap trash: [
    "~/Library/Application Support/Aorta",
    "~/Library/Preferences/com.aorta.editor.plist",
  ]
end
