class KiloProxyHeadless < Formula
  desc "Console-only local proxy for AI coding clients"
  homepage "https://github.com/rosseca/kilo-proxy"

  on_macos do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.5/kilo-proxy-headless-0.69.5-darwin-amd64.tar.gz"
      sha256 "645f97edd99d4984df69c7b193ef6d54ee3426a61e85aafb8bc3e70882b626af"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.5/kilo-proxy-headless-0.69.5-darwin-arm64.tar.gz"
      sha256 "798b8004f7644dab77758fcb85bc8c55bbf6f7d69280ea2ba49478c624a5054c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.5/kilo-proxy-headless-0.69.5-linux-amd64.tar.gz"
      sha256 "688e5bdebf88a32a6a8d2dcec3a01a6744cefe8359799ff11d0c639a1da593e1"
    end
    on_arm do
      url "https://github.com/rosseca/kilo-proxy/releases/download/v0.69.5/kilo-proxy-headless-0.69.5-linux-arm64.tar.gz"
      sha256 "329dab821a5c70d7d3f52f01c93169e4d95a6c25972e96054d6100ce294db1dd"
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
