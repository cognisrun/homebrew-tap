cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.5"
  sha256 arm:   "452249d9e504610bffbafe3ecf9818d60be7544554e485a06d4a697ee4d3ad83",
         intel: "5f60cee27705c9e2d8f9270ae00a4f94f4fbd532e8a259000e35b91a3e888388"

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
