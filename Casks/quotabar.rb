cask "quotabar" do
  version "1.0.0"
  sha256 "4c58bbb97294d7df28202a4b2b4898e5b86725fa57b50fbfb1d55f052ed4fd52"

  url "https://github.com/andreedyson/quota-bar/releases/download/v#{version}/QuotaBar-v#{version}-macos-arm64.zip"
  name "QuotaBar"
  desc "Menu bar AI quota tracker, pace marks, and thermal-aware awake guard"
  homepage "https://github.com/andreedyson/quota-bar"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "QuotaBar.app"

  zap trash: [
    "~/Library/Application Support/QuotaBar",
    "~/Library/Preferences/local.quotabar.app.plist",
  ]

  caveats <<~EOS
    QuotaBar is an unsigned open-source app. If macOS Gatekeeper blocks launch, run:
      xattr -dr com.apple.quarantine /Applications/QuotaBar.app
    Or reinstall with:
      brew install --cask --no-quarantine andreedyson/tap/quotabar
  EOS
end
