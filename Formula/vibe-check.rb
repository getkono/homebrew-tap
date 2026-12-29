# Written by getkono/vibe-check's release workflow (dist/formula.sh) on every
# stable release. Edit that script, not this file.
class VibeCheck < Formula
  desc "Opinionated polyglot check runner that replaces hand-written CI workflows"
  homepage "https://github.com/getkono/vibe-check"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/getkono/vibe-check/releases/download/v#{version}/vibe-check-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1d889b2c64df4befdfac49a7b55fce9aee5dfceef5b73f4c40c91da82f72fa42"
    end
    on_intel do
      url "https://github.com/getkono/vibe-check/releases/download/v#{version}/vibe-check-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "cd5a94b35275471ac71fc362b4b9ae6f1f1b7826339e0c2ff62cccef719e906e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getkono/vibe-check/releases/download/v#{version}/vibe-check-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "187377e9bfb58e7786479261fff3c38ed02e94e2f74f7b6df2c1bbf61234ed5b"
    end
    on_intel do
      url "https://github.com/getkono/vibe-check/releases/download/v#{version}/vibe-check-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5abde0dc486628cd7f47260beb740fbddef6e107e1aa8ac16e41d6968d9e7768"
    end
  end

  def install
    bin.install "vibe-check"
    bin.install "cargo-vibe-check"
  end

  test do
    assert_match "vibe-check #{version}", shell_output("#{bin}/vibe-check --version")
  end
end
