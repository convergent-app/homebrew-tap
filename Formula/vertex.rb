# Written by each Vertex release: a change made here by hand is overwritten.
class Vertex < Formula
  desc "Spec-driven development for teams working with AI coding agents"
  homepage "https://github.com/convergent-app/homebrew-tap"
  version "0.50.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.50.0/vertex-aarch64-apple-darwin.tar.xz"
      sha256 "d967762ec4e286334805211400eb69dc37b742f7eb265c5df7747c8ec9c3e8d2"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.50.0/vertex-x86_64-apple-darwin.tar.xz"
      sha256 "a0b6936309af4ea00d744ae973d43e2173c501295c788561560cd16fc4f32631"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.50.0/vertex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1ae7a4296f86ab3fbd630874bf22969c68d54c08b0f62630892d6d157b427501"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.50.0/vertex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "189addd6d8f45b04dc1fd378afa416844ef8786e45cd013cd58e8670510f4863"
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
