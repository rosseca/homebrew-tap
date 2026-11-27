cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.69.2"
  sha256 arm:   "7e66cd2817563a94a2ec7141cc3d7a013d3f6bf2b6faf469f913f3c058f3da7f",
         intel: "ee8607bb01391703e68a8c789153524ad5fbf33a8bd29c03e72cc1b2584d5e3d"

  url "https://github.com/rosseca/kilo-proxy/releases/download/v#{version}/kilo-proxy-#{version}-darwin-#{arch}.zip"
  name "Kilo Proxy"
  desc "Local proxy and private workspaces for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  depends_on macos: :monterey

  app "kilo-proxy-#{version}-darwin-#{arch}/Kilo Proxy.app"

  caveats <<~EOS
    This cask preserves the upstream app's signing status and macOS quarantine.
    Homebrew does not sign or notarize the app or bypass Gatekeeper.
    Your Kilo Proxy profiles and chats are not removed by this cask.
  EOS
end
