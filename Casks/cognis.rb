cask "cognis" do
  arch arm: "arm64", intel: "x86_64"

  version "0.25.1"
  sha256 arm:   "3b59b32a9b94c5d0421e9e7e695fa2f420248ed3674353059e4bbb9df971fc98",
         intel: "28f8691b9223b4598c04c343395a2b19817a9f67bdb465e756887bedffc43f84"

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
