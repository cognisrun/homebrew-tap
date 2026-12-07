cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.21.0"
  sha256 arm:   "27a5ed866f0205138d8c556f330e4891732d78aeeffe2a59beaf0e30f9cad1bb",
         intel: "b9336627ae951f47e9675a293191a119c575a42d371372db97bbb7f53407cade"

  url "https://github.com/fpytloun/cognis/releases/download/macos-v#{version}/cognis-#{version}-macos-#{arch}.dmg"
  name "Cognis"
  desc "Desktop companion for Cognis"
  homepage "https://github.com/fpytloun/cognis"

  depends_on macos: :sequoia

  app "Cognis.app"

  caveats <<~EOS
    This release is ad-hoc signed, not Apple Developer ID signed or notarized.
    After attempting to open Cognis, use System Settings > Privacy & Security >
    Open Anyway only if you trust this download. Managed devices may prohibit
    this override; contact your administrator. Do not disable Gatekeeper.
  EOS
end
