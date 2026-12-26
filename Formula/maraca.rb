class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.12/maraca-aarch64-darwin"
      sha256 "3ac505b5ae73c7065b4ddaaf7eba8eed91d07a2991d28c855b32c13549e66656"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.12/maraca-x86_64-linux"
      sha256 "1ad107fbb524751457ce440d7f73e41aca221e18ad590e68d7ac52f2648a07da"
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
    assert_match "0.1.12", shell_output("#{bin}/maraca --version")
  end
end
