class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.2/maraca-aarch64-darwin"
      sha256 "7dc8d384bef4b9b5d51ffd602c6944f2c7c78693ee8eb10092f353f9939b1287"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.2/maraca-x86_64-linux"
      sha256 "558bbd5eaac867f3865a6d134819432955c7b1cfbd23199b00245ea5214e21a6"
    end
  end

  def install
    bin.install Dir["maraca-*"].first => "maraca"
  end

  def caveats
    <<~EOS
      Install the Stage-5 Rattle + AnTT toolchain with:
        maraca toolchain install 0.1.0

      (Unofficial community project — not affiliated with Anthropic.)
    EOS
  end

  test do
    assert_match "0.1.2", shell_output("#{bin}/maraca --version")
  end
end
