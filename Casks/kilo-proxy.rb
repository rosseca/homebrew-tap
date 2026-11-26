cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.69.0"
  sha256 arm:   "d530727d235f9ea5c636cb1e83e69c07b8c7c89f48ebf67e8bcf188268813771",
         intel: "1f85bd11473eaba1ba4366fdf8d840b4e418274fe2c28a846fad60fc1984170f"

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
