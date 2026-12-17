cask "sidetuck" do
  version "1.0.0"
  sha256 "21220070b9108ccfe6e7f81f8eb8129306f23cfb152f0705c71edaa5396e1d00"

  url "https://github.com/andreedyson/sidetuck/releases/download/v#{version}/Sidetuck-v#{version}-macos-arm64.zip"
  name "Sidetuck"
  desc "Native macOS to-do drawer that tucks cleanly into your screen edge"
  homepage "https://github.com/andreedyson/sidetuck"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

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
