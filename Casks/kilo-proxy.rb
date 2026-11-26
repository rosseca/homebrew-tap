cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.69.1"
  sha256 arm:   "bcebf3b8646f0b553f275a048c5a5208099888611c1e8c9f557cb593eab05c57",
         intel: "3e0feb603b8bf44bd4d95afb831baa9d5e659e31f42f1db85f7cca31cd2d8e20"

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
