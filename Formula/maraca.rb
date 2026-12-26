class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.14/maraca-aarch64-darwin"
      sha256 "2a2f96c657e7b869d6fcd53b252091895680d4b4da06838544a79c4700cc806e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.14/maraca-x86_64-linux"
      sha256 "6b3b3556a7ad79577b2fdb8163af8788da72be341d73d660512ce0603ef48c82"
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
    assert_match "0.1.14", shell_output("#{bin}/maraca --version")
  end
end
