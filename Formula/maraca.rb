class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.35"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.35/maraca-aarch64-darwin"
      sha256 "2c825101e34d4ce925510de91fcdb1bdd9b3203b72907b0db8fe3850317db588"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.35/maraca-x86_64-linux"
      sha256 "79341d46bb06755fda537040f57f0b6bbb8cbbe55840c01f021f701450583a64"
    end
  end

  def install
    bin.install Dir["maraca-*"].first => "maraca"
    generate_completions_from_executable(bin/"maraca", "completions")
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
