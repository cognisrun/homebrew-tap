cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.22.0"
  sha256 arm:   "e6e5f86057366554a4b22039f3d9f83921383eae13713befc3b2dc9befa14b4e",
         intel: "6f560f7f674f1a0306fff23b777c61c8787d0b3630147a730661fee25b4d2657"

  url "https://github.com/cognisrun/cognis/releases/download/macos-v#{version}/cognis-#{version}-macos-#{arch}.dmg"
  name "Cognis"
  desc "Desktop companion for Cognis"
  homepage "https://github.com/cognisrun/cognis"

  livecheck do
    url :url
    regex(/^macos[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  depends_on macos: :sequoia

  app "Cognis.app"

  caveats <<~EOS
    This release is ad-hoc signed, not Apple Developer ID signed or notarized.
    After attempting to open Cognis, use System Settings > Privacy & Security >
    Open Anyway only if you trust this download. Managed devices may prohibit
    this override; contact your administrator. Do not disable Gatekeeper.
  EOS
end
