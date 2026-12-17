cask "stash" do
  version "1.0.0"
  sha256 "f16a424d52b928d84f5ce6bec8fb83b8713bb966d72b70401a7c725762909bd9"

  url "https://github.com/andreedyson/stash/releases/download/v#{version}/Stash-v#{version}-macos-arm64.zip"
  name "Stash"
  desc "Menu bar vault for screenshots, snippets, and web links with Vision OCR"
  homepage "https://github.com/andreedyson/stash"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Stash.app"

  zap trash: [
    "~/Library/Application Support/Stash",
    "~/Library/Preferences/local.andre.Stash.plist",
  ]

  caveats <<~EOS
    Stash is an unsigned open-source app. If macOS Gatekeeper blocks launch, run:
      xattr -dr com.apple.quarantine /Applications/Stash.app
    Or reinstall with:
      brew install --cask --no-quarantine andreedyson/tap/stash
  EOS
end
