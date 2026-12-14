cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.69.5"
  sha256 arm:   "88ab1dd4aa794491e83e71d66fa383878d99e9a07f721cdb7212e276dd6a823f",
         intel: "ef058b38feed44dba32fa4bc1ec585b569eb173830a62fd4dca83c49ddc02e69"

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
