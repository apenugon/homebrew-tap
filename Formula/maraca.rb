class Maraca < Formula
  desc "Cargo-like package manager, zero-Bazel build/prove driver, and MCP server for Rattle"
  homepage "https://maraca.dev"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.0/maraca-aarch64-darwin"
      sha256 "36f5676076a8c9ce78aefb203b4e4b9c1a23b5024ffcf3db3d6c887398d86f10"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/apenugon/maraca/releases/download/v0.1.0/maraca-x86_64-linux"
      sha256 "38a11b7f7fd15778858eaad3d5878c6c07ba266645d2a5474778ab86dcd5f463"
    end
  end

  def install
    bin_name = OS.mac? ? "maraca-aarch64-darwin" : "maraca-x86_64-linux"
    bin.install bin_name => "maraca"
  end

  test do
    assert_match "maraca", shell_output("#{bin}/maraca --version")
    assert_match "verify-log", shell_output("#{bin}/maraca --help")
  end
end
