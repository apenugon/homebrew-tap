class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.34"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.34/maraca-aarch64-darwin"
      sha256 "00cf7e0d4eb0343cfc14e3cab15835179ef8a555172bf1aa5bfe1e88d1fbd717"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.34/maraca-x86_64-linux"
      sha256 "986c534ba9a1baf82dd2f7e822e807c1c527887a507b18939fb02eef3d2aff2b"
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
