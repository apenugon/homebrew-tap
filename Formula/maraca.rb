class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.16/maraca-aarch64-darwin"
      sha256 "3363beff63dac0417409b182eb4053fc0db3ee2c1c3a6651aa521052c7af38b0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.16/maraca-x86_64-linux"
      sha256 "23feba345cfd43da6a4bbf0763515950a96c20c017d7b7337334d94232bfc2c0"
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
    assert_match "0.1.16", shell_output("#{bin}/maraca --version")
  end
end
