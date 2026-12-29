cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.27.0"
  sha256 arm:   "e3fc097784c65ba252e5c6f9bf34cb5450792097ae462f5723aa6d1d53127925",
         intel: "1abe560e75dc20e2b9b31282c2daab9d8b9cc992eb7d24385b404b39493ca2d6"

  url "https://github.com/cognisrun/cognis/releases/download/v#{version}/cognis-#{version}-macos-#{arch}.dmg"
  name "Cognis"
  desc "Desktop companion for Cognis"
  homepage "https://github.com/cognisrun/cognis"

  depends_on macos: :sequoia

  app "Cognis.app"

  caveats <<~EOS
    This release is ad-hoc signed, not Apple Developer ID signed or notarized.
    After attempting to open Cognis, use System Settings > Privacy & Security >
    Open Anyway only if you trust this download. Managed devices may prohibit
    this override; contact your administrator. Do not disable Gatekeeper.
  EOS
end
