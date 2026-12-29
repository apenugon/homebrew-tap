class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.22"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.22/maraca-aarch64-darwin"
      sha256 "42cc027cb1cd0bbbb1d2556b8e5d3f43f07f13e024a5cdde80dea42be5ad0bbf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.22/maraca-x86_64-linux"
      sha256 "792b3d88654be7571ba9d78ee2ae735e1a2e7de42debf2d1117402c203949293"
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
