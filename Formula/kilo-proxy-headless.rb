class KiloProxyHeadless < Formula
  desc "Console-only local proxy for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  on_macos do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.70.1/kilo-proxy-headless-0.70.1-darwin-amd64.tar.gz"
      sha256 "f514dba21dfd0ba7bb61cca7adb436e1d76fe22a0c19ef23475c98aac253082c"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.70.1/kilo-proxy-headless-0.70.1-darwin-arm64.tar.gz"
      sha256 "02719abad5ca25546613718253c4512eb41cbefa8025c49538037cd4e751d2c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.70.1/kilo-proxy-headless-0.70.1-linux-amd64.tar.gz"
      sha256 "2516bc11bb8cfd87c5e12d77b17ab53f29fd72ba08ed0fabf3c1872a1dfbe018"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.70.1/kilo-proxy-headless-0.70.1-linux-arm64.tar.gz"
      sha256 "7d89bbc594ca72dc76ba2df12ec43db727ecdd0a290934338ed48c92ee18d72c"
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
