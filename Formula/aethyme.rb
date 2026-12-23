# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.284/aethyme-v0.8.284-aarch64-apple-darwin.tar.gz"
      sha256 "9646502ee1d0dbac4180b2225284ae1a39622696dbccba913de898e2b5acab8f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.284/aethyme-v0.8.284-x86_64-apple-darwin.tar.gz"
      sha256 "e69c0f20d27f201986b5f00cb8394d34cf8eb92410e1496db3a7219f9bc6873d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.284/aethyme-v0.8.284-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85d468b0415afe69c5d7b08fbf1b2d2364e9c6e0abb0632f7f066f05cdcb9ec5"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.284/aethyme-v0.8.284-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b963c9cfae19b8ff04e9b823f678b5b357781cbd5dc66ed1f76bf04bfaa11aba"
    end
  end

  def install
    bin.install "aethyme", "aethyme-engine-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aethyme --version")
    assert_match version.to_s, shell_output("#{bin}/aethyme-engine-cli --version")
    system bin/"aethyme", "broker", "quick-test"
  end
end
