# Written by each Vertex release: a change made here by hand is overwritten.
class Vertex < Formula
  desc "Spec-driven development for teams working with AI coding agents"
  homepage "https://github.com/convergent-app/homebrew-tap"
  version "0.50.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.50.1/vertex-aarch64-apple-darwin.tar.xz"
      sha256 "47221212fafe0ee674e2f393d585c8ec5a45f7aafe2bb1fda27f5bd5a1b04055"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.50.1/vertex-x86_64-apple-darwin.tar.xz"
      sha256 "28a1ee0dee14c9f6f2a8440c7490739b946bdfd3829d8e8aef92f80d5c0b9743"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.50.1/vertex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bbea760807e77adf0b2f493237be0e686afc63cab627fd70611cde6f9c4e3cfb"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.50.1/vertex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5c062d6466b3e8761626dab2fa8b28bfbf169c24bf7b0f73371ce61bee927bb4"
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
