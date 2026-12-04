class KiloProxyHeadless < Formula
  desc "Console-only local proxy for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  on_macos do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.3/kilo-proxy-headless-0.69.3-darwin-amd64.tar.gz"
      sha256 "80ff312ce45c9620b9ee4cebc324259b27075eebe8e42f6b280b0ec2d9b95fe5"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.3/kilo-proxy-headless-0.69.3-darwin-arm64.tar.gz"
      sha256 "0acbd921b4e864a8de8430f16d392802c761286cca64b666f697081ee0f8314a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.3/kilo-proxy-headless-0.69.3-linux-amd64.tar.gz"
      sha256 "4cc6b887e453d38b3eecaac8221fccac4416c4b593d0b0622b0382c957e04bf7"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.3/kilo-proxy-headless-0.69.3-linux-arm64.tar.gz"
      sha256 "425625ff1aa5cbff3078d7783fd62b13bff18597524097aaf86e304f6e29f7c3"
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
