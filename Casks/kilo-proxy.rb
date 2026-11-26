cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.68.11"
  sha256 arm:   "9f68ed1e67be8f50ac2d7d6af15b99fd8ff99301218af8547d69756888463470",
         intel: "7d7aa8cf61f4f1da01366a2ae8facab1f8cdb590f22e5400c60c68453d68bf9c"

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
