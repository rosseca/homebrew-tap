cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.70.1"
  sha256 arm:   "eedb6de271e1be46652ff122fea2f470fd9f2f3fed61ed84859f3dea3da5c109",
         intel: "f2d82bf33173b2ab6b3db8b1c4340ced59078f7dcfbc854a99fe3703005a7781"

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
