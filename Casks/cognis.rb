cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.20.1"
  sha256 arm:   "bafc1a40af18931cc5171e5d7f1d7f38143d85ff89cf8818b8ca64b61dc53c74",
         intel: "7c63b58608d363c895bbf2f5e0c1c915d113d654b68fdcfbc152839549611b81"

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
