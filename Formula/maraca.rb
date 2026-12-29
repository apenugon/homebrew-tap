class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.30"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.30/maraca-aarch64-darwin"
      sha256 "c4b5e174b4d5a32f38e7cd94d60c414cc1dab2476ac7d74060cc150b2c157609"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.30/maraca-x86_64-linux"
      sha256 "6fcff5eacc92479ec25a116120364580611cbd8f160437fb76f9c168d0fdfb68"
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
    assert_match version.to_s, shell_output("#{bin}/maraca --version")
  end
end
