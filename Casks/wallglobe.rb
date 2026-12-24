# Template for Casks/wallglobe.rb in https://github.com/spielkind/homebrew-tap.
# The release workflow fills in version and sha256 and pushes it there.
cask "wallglobe" do
  version "0.8.2"
  sha256 "35c8b35afbb22328dd304f624f5c90bc91c193303d8cb68e2da9e9a1acaa7c0d"

  url "https://github.com/spielkind/wallglobe/releases/download/v#{version}/Wallglobe-#{version}.zip"
  name "Wallglobe"
  desc "Menu bar app that sets the Bing or Windows Spotlight image of the day as wallpaper"
  homepage "https://github.com/spielkind/wallglobe"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Wallglobe.app"

  # Wallglobe is ad-hoc signed but not notarized (that needs a paid Apple Developer
  # account), so Gatekeeper would block the first start. The release zip carries a
  # signed build provenance: gh attestation verify Wallglobe-<version>.zip --repo spielkind/wallglobe
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Wallglobe.app"]
  end

  uninstall quit: "io.github.spielkind.wallglobe"

  zap trash: [
    "~/Library/Application Scripts/io.github.spielkind.wallglobe",
    "~/Library/Containers/io.github.spielkind.wallglobe",
  ]

  caveats <<~EOS
    Downloaded images are kept in ~/Pictures/Wallglobe (or the folder chosen in Settings);
    `brew uninstall --zap` does not delete them.
  EOS
end
