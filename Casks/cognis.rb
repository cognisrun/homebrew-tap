cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.28.0"
  sha256 arm:   "4c8a608560aae685b7277cfe05279e0d52519b6e6440afb841fa95d90003cfeb",
         intel: "01571e0c436c024c69a05fa2f816887f11ced1c0f22a4cd764dee16e7359e9fc"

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
