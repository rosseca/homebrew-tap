class KiloProxyHeadless < Formula
  desc "Console-only local proxy for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  on_macos do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.70.0/kilo-proxy-headless-0.70.0-darwin-amd64.tar.gz"
      sha256 "218ce54c2679ea295280a112c60509599a9ec2ca405b9d65b8a56b6468788b19"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.70.0/kilo-proxy-headless-0.70.0-darwin-arm64.tar.gz"
      sha256 "3a64b92c7f162ac11d7eb8663afb1c51abbfab11b71c9b188b7871bbc4e64235"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.70.0/kilo-proxy-headless-0.70.0-linux-amd64.tar.gz"
      sha256 "6a54589fb94594970757956fc980e7886eec74a41604a649ace6748ec211f5b0"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.70.0/kilo-proxy-headless-0.70.0-linux-arm64.tar.gz"
      sha256 "ac5a3da4f3d59f56e91c788aa89d2bef0a2f8cf40a677f5be7ba56b75fcdd337"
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
