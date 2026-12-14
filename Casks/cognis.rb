cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.25.0"
  sha256 arm:   "eb2b06df235553727c53639936c403ee6a70b6a139a5b140facd472108951351",
         intel: "a810e0f50588ec7522a182be6d8745963e6e7009283395c3ffb1dcac6081ed01"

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
