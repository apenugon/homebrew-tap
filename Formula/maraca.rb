class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.25"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.25/maraca-aarch64-darwin"
      sha256 "e334efee55ff6951c1b026075eab784d794676bf7a316c3db637e47949f9d0cd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.25/maraca-x86_64-linux"
      sha256 "c32102dc8655b31d383948153045f08235ae5b95dfe45af11341f32a30cd8dc8"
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
