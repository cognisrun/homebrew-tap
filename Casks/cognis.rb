cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.4"
  sha256 arm:   "bc97a7c5b198257582fabab769e92b7cf985940ae8a03ebbd1b2144bb44cd955",
         intel: "201e9a6c87077410a0dd8b816e1c82accdb599d98b7213b96d8cdc9f7ef26fee"

  url "https://github.com/cognisrun/cognis/releases/download/macos-v#{version}/cognis-#{version}-macos-#{arch}.dmg"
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
