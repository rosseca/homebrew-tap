class KiloProxyHeadless < Formula
  desc "Console-only local proxy for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  on_macos do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.4/kilo-proxy-headless-0.69.4-darwin-amd64.tar.gz"
      sha256 "009bbb81c60406eff3603700a00ee06197751f4c93aa2b7c0ee3a2fe66bd667f"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.4/kilo-proxy-headless-0.69.4-darwin-arm64.tar.gz"
      sha256 "7b5330f4a7ffb5158a744d03a3e12b044c3d095a8be6109a9a3b7b09d8a63df9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.4/kilo-proxy-headless-0.69.4-linux-amd64.tar.gz"
      sha256 "d4cb3d5afb4b4d16cf0c3c3d446a596399511f879d87340b7afea57099ffb178"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.4/kilo-proxy-headless-0.69.4-linux-arm64.tar.gz"
      sha256 "16eeabf7d039317871e5e4a4d04d2b9f956b3991c637dfe0e8922b9b65a60097"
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
