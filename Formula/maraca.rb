class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.32"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.32/maraca-aarch64-darwin"
      sha256 "7327460121828a998c6eb1f390671157040ab7bcaffc47d743bd99c92763336d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.32/maraca-x86_64-linux"
      sha256 "7b54e3261af16f5ade0c51268250c364af4c3bd177d1d0970dae35df84fcc576"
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
