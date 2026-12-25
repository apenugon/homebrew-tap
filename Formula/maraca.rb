class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.11/maraca-aarch64-darwin"
      sha256 "18179b972bdbea0d4122ae078ccbe033bdf19b233e041320df3430487c0a477b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.11/maraca-x86_64-linux"
      sha256 "9bd4c29ce0cb430a6912a18909e7e11646974535f2b0a86b2b0fb4249926a0aa"
    end
  end

  def install
    bin.install Dir["maraca-*"].first => "maraca"
  end

  def caveats
    <<~EOS
      Install the latest Rattle + AnTT toolchain with:
        maraca toolchain install latest

      (Unofficial community project — not affiliated with Anthropic.)
    EOS
  end

  test do
    assert_match "0.1.11", shell_output("#{bin}/maraca --version")
  end
end
