class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.17/maraca-aarch64-darwin"
      sha256 "14f7b857fc7351788fe6fa10b4f839216cdd4fb63dde43a6e84bc38c4511a28a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.17/maraca-x86_64-linux"
      sha256 "0874604b784b8b4785282990d924c8dd4df768a66a556437e0ec3b86a02fcab8"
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
    assert_match "0.1.17", shell_output("#{bin}/maraca --version")
  end
end
