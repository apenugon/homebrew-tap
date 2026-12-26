class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.13/maraca-aarch64-darwin"
      sha256 "10e34e98461f89e51042ed0715c5ee5afa2f1e69a31fd9f79aac82d454acbe3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.13/maraca-x86_64-linux"
      sha256 "9a1d280de5f6b1a81f3f6d86d82ef5c162b59e38b4fd24657fc251d21d93e179"
    end
  end

  def install
    bin.install Dir["maraca-*"].first => "maraca"
  end

  def caveats
    <<~EOS
      Install the latest Rattle + AnTT toolchain with:
        maraca toolchain install latest

      Configure MCP in your coding agents with:
        maraca mcp install

      (Unofficial community project — not affiliated with Anthropic.)
    EOS
  end

  test do
    assert_match "0.1.13", shell_output("#{bin}/maraca --version")
  end
end
