# Written by each Vertex release: a change made here by hand is overwritten.
class Vertex < Formula
  desc "Spec-driven development for teams working with AI coding agents"
  homepage "https://github.com/convergent-app/homebrew-tap"
  version "0.48.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.48.1/vertex-aarch64-apple-darwin.tar.xz"
      sha256 "b785ec70256a8aa9c0608aebbcceef1da36e764de2d28213d355bd58067dc6b7"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.48.1/vertex-x86_64-apple-darwin.tar.xz"
      sha256 "9d3b81e5391c0897e21ddf48fd26a35be3170ad9ca246156ec9c3555680943de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.48.1/vertex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "40d78af777c724a9b45487f74faf260169020e6b2c158a737482a31cb1640eb9"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.48.1/vertex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "868ab65376c5cf648a81b480b88acd30c4bef68d44f1f2f9dfc9a6a9b0415e20"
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
