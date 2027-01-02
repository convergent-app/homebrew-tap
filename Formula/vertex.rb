# Written by each Vertex release: a change made here by hand is overwritten.
class Vertex < Formula
  desc "Spec-driven development for teams working with AI coding agents"
  homepage "https://github.com/convergent-app/homebrew-tap"
  version "0.51.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.51.0/vertex-aarch64-apple-darwin.tar.xz"
      sha256 "ea745de42fccf4b5c9faa8bdb7482118e341d5e7a5fac94ec61163001c1e0957"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.51.0/vertex-x86_64-apple-darwin.tar.xz"
      sha256 "b6815d3eb8748da9d0f059f3b4b754181ef4f8944c241acfd3dff1cb970239cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.51.0/vertex-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "469a0d1785410d5e7564b895ac335ff5032b1462a61cafc210509430c7c01feb"
    end
    on_intel do
      url "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v0.51.0/vertex-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b88db8e407d0987cedcd44d2349fd20703c2f2a9e5a0dfd85ad65a5291d96b4a"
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
