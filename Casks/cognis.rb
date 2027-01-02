cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.29.0"
  sha256 arm:   "d221d0add942b2174d8b623cef7484981cd88fe9b8473e2bd53217be47fcaab3",
         intel: "8c01494cb17a0afdb0af6ce1d59f9c4646431334f4b59f41539ac9f9c3592d5a"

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
