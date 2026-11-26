class KiloProxyHeadless < Formula
  desc "Console-only local proxy for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  on_macos do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.68.11/kilo-proxy-headless-0.68.11-darwin-amd64.tar.gz"
      sha256 "f76b2d17ba8d327eb5acff45365a86d01ae8041d57c6a2d92df53dd7b0bb747d"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.68.11/kilo-proxy-headless-0.68.11-darwin-arm64.tar.gz"
      sha256 "7d6c286eae7949f96c395bb19e3bae7a17a8c3f24fee9938b42f7157b52c6907"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.68.11/kilo-proxy-headless-0.68.11-linux-amd64.tar.gz"
      sha256 "ce9f9ecd10f4d41fdd5a711081581b578edefa78a6a8a51f3b3e63db3ec1c65d"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.68.11/kilo-proxy-headless-0.68.11-linux-arm64.tar.gz"
      sha256 "ae3e7bf4c6be8439ae25266e95c23af7c7a9c3684320457e9093dfabc666d20f"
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
