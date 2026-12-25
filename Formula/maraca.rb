class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.10/maraca-aarch64-darwin"
      sha256 "aaf1f6028519eabc3399cdbf9cd7e3eae4a0fbbf088a77192a71ab3d279e016d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.10/maraca-x86_64-linux"
      sha256 "8a459b3835f10625b9c492332eb07eba49adb4ac59846c4131753d2ebcf13934"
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
    assert_match "0.1.3", shell_output("#{bin}/maraca --version")
  end
end
