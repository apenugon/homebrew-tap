class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.27"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.27/maraca-aarch64-darwin"
      sha256 "d61fe73cccee039f81fb33c146030e42d8e9b1a15df35cd0ed647b3d18019aab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.27/maraca-x86_64-linux"
      sha256 "44203fcf19d10cd11c2967c81a52c5641f89a8911db8b9d9a5566cdfdbff796f"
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
