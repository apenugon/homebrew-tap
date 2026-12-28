class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.19/maraca-aarch64-darwin"
      sha256 "2af147378de0c4082cb9b5ad2643c05ee32c98ff39ff741e555bf3065028414d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.19/maraca-x86_64-linux"
      sha256 "1d22d410af10b2ee5ee0e4c2b7eb8647eb6403fede4270fd658450908c07e951"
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
