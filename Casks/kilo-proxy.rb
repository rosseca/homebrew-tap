cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.70.0"
  sha256 arm:   "3955253094c7278c6aea7fb587dc04d86854b5707c184477c5887f3dad4af638",
         intel: "3ec8bcd1c6b8d96854c022eb8612b4b4512d36f9949d66718d0fc444e3f1b75c"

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
