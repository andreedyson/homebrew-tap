cask "pinsnap" do
  version "2.0.0"
  sha256 "7b1a51abcb3bd489ae2298a88f260e7224e5da6b4835ddd1a75cfc868ee073e0"

  url "https://github.com/andreedyson/pinsnap/releases/download/v#{version}/PinSnap_#{version}_aarch64.dmg"
  name "PinSnap"
  desc "Screenshot-to-prompt annotator for AI coding agents"
  homepage "https://github.com/andreedyson/pinsnap"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "PinSnap.app"

  zap trash: [
    "~/Library/Application Support/com.pinsnap.desktop",
    "~/Library/Caches/com.pinsnap.desktop",
    "~/Library/Preferences/com.pinsnap.desktop.plist",
    "~/Library/WebKit/com.pinsnap.desktop",
  ]

  caveats <<~EOS
    PinSnap is an unsigned open-source app. If macOS Gatekeeper blocks launch, run:
      xattr -dr com.apple.quarantine /Applications/PinSnap.app
    Or reinstall with:
      brew install --cask --no-quarantine andreedyson/tap/pinsnap
  EOS
end
