cask "sidetuck" do
  version "1.1.1"
  sha256 "15bd160b398461a71656dcbdca01cb8272a7937b62de5b68fe2c26c3e2881633"

  url "https://github.com/andreedyson/sidetuck/releases/download/v#{version}/Sidetuck-v#{version}-macos-arm64.zip"
  name "Sidetuck"
  desc "Native to-do drawer that tucks cleanly into your screen edge"
  homepage "https://github.com/andreedyson/sidetuck"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Sidetuck.app"

  zap trash: [
    "~/Library/Application Support/Sidetuck",
    "~/Library/Preferences/app.sidetuck.Sidetuck.plist",
  ]

  caveats <<~EOS
    Sidetuck is an unsigned open-source app. If macOS Gatekeeper blocks launch, run:
      xattr -dr com.apple.quarantine /Applications/Sidetuck.app
    Or reinstall with:
      brew install --cask --no-quarantine andreedyson/tap/sidetuck
  EOS
end
