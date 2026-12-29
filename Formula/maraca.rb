class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.24/maraca-aarch64-darwin"
      sha256 "ac790a80d87422138dffd5f382c2ba96d8dfb0ad72366538cc75557e303f6478"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.24/maraca-x86_64-linux"
      sha256 "26493cc28ac0583f5961b341d30e6560d63cf18af48f4ef663fc292d37fe8911"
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
    assert_match "0.1.19", shell_output("#{bin}/maraca --version")
  end
end
