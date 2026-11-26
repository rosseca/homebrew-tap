class KiloProxyHeadless < Formula
  desc "Console-only local proxy for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  on_macos do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.0/kilo-proxy-headless-0.69.0-darwin-amd64.tar.gz"
      sha256 "e57c1d87ab055dfb50703e56b027e6dd8f36ed2543316fbd85c11c342d83ad89"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.0/kilo-proxy-headless-0.69.0-darwin-arm64.tar.gz"
      sha256 "ecfd8f6bd8b6fc307e118821166a442eb286027f21e7e647f82a95747531509a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.0/kilo-proxy-headless-0.69.0-linux-amd64.tar.gz"
      sha256 "08c4f0c6977f959e1520079946226a0dd32717fba405ffd4ab77c7f7f3c7f050"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.0/kilo-proxy-headless-0.69.0-linux-arm64.tar.gz"
      sha256 "1d5118bf41a4498c28e59fa965a53c75ac196f12976371dd695c551828f73fcf"
    end
  end

  def install
    bin.install "kilo-proxy-headless"
    pkgshare.install "README.md", "THIRD-PARTY-NOTICES.txt", "docs", "third_party"
  end

  def caveats
    <<~EOS
      Setup is explicit: run kilo-proxy-headless help to get started.
      The headless profile is separate from the desktop app by default.

      Kilo Proxy's own service and terminal wrappers record the current binary
      path. Before upgrading, stop and uninstall an installed Kilo Proxy service.
      After upgrading, reinstall your terminal commands and service with the
      same --config-dir, then start the service. Profiles are preserved.
      This formula does not install a service or terminal wrappers automatically.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/kilo-proxy-headless --version").strip
    library = {
      schemaVersion: 1,
      defaultModel:  "vendor/test",
      models:        [{
        id:              "vendor/test",
        contextPreset:   "custom",
        contextWindow:   32_768,
        reasoningCustom: true,
        reasoningLevels: ["high"],
        reasoningEffort: "high",
      }],
    }
    (testpath/"models.json").write JSON.generate(library)
    system bin/"kilo-proxy-headless", "--config-dir", testpath/"profile",
           "models", "import", testpath/"models.json"
    exported = JSON.parse(shell_output("#{bin}/kilo-proxy-headless --config-dir #{testpath}/profile models export -"))
    assert_equal "vendor/test", exported.fetch("defaultModel")
    model = exported.fetch("models").fetch(0)
    assert_equal "vendor/test", model.fetch("id")
    assert_equal 32_768, model.fetch("contextWindow")
    assert_equal "high", model.fetch("reasoningEffort")
  end
end
