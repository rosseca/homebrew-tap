cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.69.4"
  sha256 arm:   "ebb1cc1f3264734d69023470eeeea672486f97a61308580887162dc78b8a27f7",
         intel: "8d15f2cc858899ddc65baafdf39fdf1b336de6d0e24a4c3304a85dc7d54369a0"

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
