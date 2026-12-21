class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.1/maraca-aarch64-darwin"
      sha256 "1002cbe93b6bfc70b89f6db450c4c1892235d02ad1486a7deb516f43696f5d69"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.1/maraca-x86_64-linux"
      sha256 "cb047ba54619956548c0a4bc79c98fadad740a460f563cfbe1ceba63b8040b40"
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
    assert_match "0.1.1", shell_output("#{bin}/maraca --version")
  end
end
