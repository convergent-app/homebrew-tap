# Written by each Vertex release: a change made here by hand is overwritten.
class Vertex < Formula
  desc "Spec-driven development for teams working with AI coding agents"
  homepage "https://github.com/convergent-app/homebrew-tap"
  version "0.49.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.49.0/vertex-aarch64-apple-darwin.tar.xz"
      sha256 "af232ac84cd5866cb2235e7b68e594066aa0eb9521e857a2bf07a2b30e5b8e8a"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.49.0/vertex-x86_64-apple-darwin.tar.xz"
      sha256 "9459315ef7ef5b087d653542ed2bb76d2cf83fd9c086b1283ec0e7bd39b33ed7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.49.0/vertex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b19c99badb89c4b63f6ea908001c346e569749c6fe0551bdb19e3a55af485752"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.49.0/vertex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0ce2bdb8bd1b282b8a2291e8d78462e322fe85a4ecf48531657862c2690c5908"
    end
  end

  def install
    # Stops here when the program can't run on this system.
    system "./vertex", "--version"
    # vertex finds its helper only beside its own real path.
    bin.install "vertex", "vertex-embed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vertex --version")
  end
end
