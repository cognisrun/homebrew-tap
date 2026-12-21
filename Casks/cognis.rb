cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.26.0"
  sha256 arm:   "1f7b5024c3611a30d260cfe14686359f3b5148275793cab1372b352c12b44398",
         intel: "d684d759fc76e0969333af79fa167258b9bcc66166a1a84bf0cfae35840e876e"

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
