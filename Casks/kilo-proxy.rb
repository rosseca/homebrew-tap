cask "kilo-proxy" do
  arch arm: "arm64", intel: "amd64"

  version "0.69.3"
  sha256 arm:   "06ffd9806d22b65c268e1629ed39f6d3ee7b2aca564104dada4b2367c6d9bb84",
         intel: "5ba37bef0c5220665f03a9c39486f5bd1ae59900a4adfb1125be044fc40f0ac0"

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
