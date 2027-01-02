# Written by each Vertex release: a change made here by hand is overwritten.
class Vertex < Formula
  desc "Spec-driven development for teams working with AI coding agents"
  homepage "https://github.com/convergent-app/homebrew-tap"
  version "0.52.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.52.0/vertex-aarch64-apple-darwin.tar.xz"
      sha256 "0deb8d12444ea56f00585db514dca1d7de0d7a09faac5353fd9da07e1e90aaea"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.52.0/vertex-x86_64-apple-darwin.tar.xz"
      sha256 "30e72a77dd405b08608f7f9330e4ea0e434d24b06e970fad58a8f5c5bd1386f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.52.0/vertex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "232504e793063c290cf481e2a83f94629604bff5d5f32d095df27374124089b6"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.52.0/vertex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "965174588097dc69b65a289e727187724a18b4fd555e09a73496e14f2e42305b"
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
