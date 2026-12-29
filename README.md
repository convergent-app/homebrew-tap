# Convergent's Homebrew tap

Vertex: spec-driven development for teams working with AI coding agents.

## Install

With [Homebrew](https://brew.sh), on macOS or Linux:

```sh
brew install convergent-app/tap/vertex
vertex --version
```

## Update

```sh
brew update
brew upgrade vertex
```

If `vertex --version` still prints an older version, another copy comes first on your `PATH`: `which -a vertex` lists them all.

## Without Homebrew

1. On the [Releases page](https://github.com/convergent-app/homebrew-tap/releases), find the newest Vertex release, and the file for your machine:

   | Machine | File |
   |---|---|
   | macOS, Apple silicon | `vertex-aarch64-apple-darwin.tar.xz` |
   | macOS, Intel | `vertex-x86_64-apple-darwin.tar.xz` |
   | Linux, x86-64 | `vertex-x86_64-unknown-linux-gnu.tar.xz` |
   | Linux, ARM64 | `vertex-aarch64-unknown-linux-gnu.tar.xz` |

2. Download it and unpack it, with the release's version and your file's name in the first two lines:

   ```sh
   version=<version>
   name=vertex-aarch64-apple-darwin
   curl -fLO "https://github.com/convergent-app/homebrew-tap/releases/download/vertex-v$version/$name.tar.xz"
   tar -xJf "$name.tar.xz"
   ```

   On Linux, `tar` needs `xz` (on Debian or Ubuntu, `sudo apt install xz-utils`).

3. Put both programs in one folder on your `PATH`, such as `~/.local/bin`. `vertex` finds its helper, `vertex-embed`, only beside itself.

   ```sh
   mkdir -p ~/.local/bin
   mv "$name/vertex" "$name/vertex-embed" ~/.local/bin/
   vertex --version
   ```

   If `vertex` isn't found, add `~/.local/bin` to your `PATH`.

To update, do the same with the newer release.

On Linux, use a system with glibc 2.39 or later, such as Ubuntu 24.04, Debian 13 or Fedora 40; `ldd --version` prints yours.

## This repository

Each Vertex release updates this repository by itself: its programs are under Releases, and the formula in `Formula/` names them with their checksums. Changes made here by hand are overwritten.
