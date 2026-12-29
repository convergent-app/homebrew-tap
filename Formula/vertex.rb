# Written by each Vertex release: a change made here by hand is overwritten.
class Vertex < Formula
  desc "Spec-driven development for teams working with AI coding agents"
  homepage "https://github.com/convergent-app/homebrew-tap"
  version "0.47.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.47.0/vertex-aarch64-apple-darwin.tar.xz"
      sha256 "e29932592e1b742514644a1f2cb28fa3693bbd5b05a48343ba156b49ba26219f"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.47.0/vertex-x86_64-apple-darwin.tar.xz"
      sha256 "61357c2a6063ae807b6ab26d231e1e45a816916730d7ad2e3a44464697f3c257"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.47.0/vertex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "af424a4cdefa1e2fbdbd9cac572482e14f679b272971f7733003decc0bbf535a"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.47.0/vertex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "00d8d31cf726ddab6b6af9e3a507b350103a21ad5fe2050d379ffe0631afef1a"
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
