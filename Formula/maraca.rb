class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.36"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.36/maraca-aarch64-darwin"
      sha256 "53abf726beebeb051560d340fbbe03a2e2e38bce6de02d207fd1715c88301c1d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.36/maraca-x86_64-linux"
      sha256 "621148759df12f4563764755d8218913af0dab9a881cce9dbe7928d7f91025d5"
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
