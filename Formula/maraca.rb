class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.18/maraca-aarch64-darwin"
      sha256 "48e7d33856554d211e432fa43d6e3a18a0bda2a37b666efbc9392d1d004a0ee9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.18/maraca-x86_64-linux"
      sha256 "80eb725c6e3798536a3668541949054c7f0c57cbf7e773a5f07397b625f6152c"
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
    assert_match "0.1.18", shell_output("#{bin}/maraca --version")
  end
end
