# Written by each Vertex release: a change made here by hand is overwritten.
class Vertex < Formula
  desc "Spec-driven development for teams working with AI coding agents"
  homepage "https://github.com/convergent-app/homebrew-tap"
  version "0.48.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.48.0/vertex-aarch64-apple-darwin.tar.xz"
      sha256 "ef8b16f20bab48f1b2f7eb1b26753264cb40f11a753585826daf6068e007c8e6"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.48.0/vertex-x86_64-apple-darwin.tar.xz"
      sha256 "ad5c413e95cf836775067a221f423e0fb8f42a65784b8a24bf3ac3e81a29a2d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.48.0/vertex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7f3aa6cf3b6663358646e3b362983ab91457e38b4972a3bd444d8d9593e43c6d"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.48.0/vertex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2bf519daa13bd6ae79b914c5bc4993f4a95647c7f1466836c0a25b8f99cbd35b"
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
