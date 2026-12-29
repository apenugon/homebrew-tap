class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.31"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.31/maraca-aarch64-darwin"
      sha256 "bfba66b7fedfc01c192786bdc174df1c971336dd30903ee3e320ace68d1c995c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.31/maraca-x86_64-linux"
      sha256 "1182cada78313b8795f86d4ecb04a76e41fc6b003a459821d32ae91c920e8dc1"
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
