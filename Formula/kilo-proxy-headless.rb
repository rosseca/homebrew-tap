class KiloProxyHeadless < Formula
  desc "Console-only local proxy for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  on_macos do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.2/kilo-proxy-headless-0.69.2-darwin-amd64.tar.gz"
      sha256 "9e9b978afe60aa0414dbf2d5aa5574d4980a5bc0ca59315b44cbb45546763a86"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.2/kilo-proxy-headless-0.69.2-darwin-arm64.tar.gz"
      sha256 "8f1d25e3cf306c9abe894c0c46ad6b1d92796ee19e5f0f1eccfa8c9d24e3698f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.2/kilo-proxy-headless-0.69.2-linux-amd64.tar.gz"
      sha256 "5bad093c82402b20f0d993ad9ac91e4d3b5331c5ee39d0986753ea82e5584b17"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.2/kilo-proxy-headless-0.69.2-linux-arm64.tar.gz"
      sha256 "d11683c41f89bf7570cc68616f413493c99b8a3e8670b5af228540e6dda6b766"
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
