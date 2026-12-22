class Maraca < Formula
  desc "Formally verified package manager and build system for the Rattle language"
  homepage "https://maraca.dev"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.3/maraca-aarch64-darwin"
      sha256 "0f3d0a8676a74229aded6e815e6ba926001d58fee8ede98d34ea013837731036"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.3/maraca-x86_64-linux"
      sha256 "bb183c424e71abe965bb3f9aec5c9445ce75634806489e6baaf16ed70a379e91"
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
