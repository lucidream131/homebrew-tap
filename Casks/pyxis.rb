cask "pyxis" do
  version "0.1.0"
  sha256 "36ff88f462903ee1ef0b75ead0bf30a811572ef5cc9097717dfe103b791b777f"

  url "https://github.com/lucidream131/homebrew-tap/releases/download/pyxis-v#{version}/Pyxis-#{version}-arm64.zip"
  name "Pyxis"
  desc "Lightweight floating macOS shelf with on-device Apple Intelligence & multi-backend AI"
  homepage "https://github.com/lucidream131/homebrew-tap"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "Pyxis.app"

  caveats <<~EOS
    Pyxis is ad-hoc signed without paid Apple Developer ID notarization.
    If macOS Gatekeeper blocks the first launch, run:
      xattr -cr /Applications/Pyxis.app
  EOS

  zap trash: [
    "~/Library/Application Support/Pyxis",
    "~/Library/Preferences/com.pyxis.app.plist",
    "~/Library/Caches/com.pyxis.app"
  ]
end
