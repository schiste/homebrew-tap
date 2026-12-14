# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.253/aethyme-v0.8.253-aarch64-apple-darwin.tar.gz"
      sha256 "0105b9387537a8abefcd0054a5218c19a6e45f71659c27288cee8b12e0e8a68d"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.253/aethyme-v0.8.253-x86_64-apple-darwin.tar.gz"
      sha256 "b160eff96961ffaa8f58639fba799c54d2da16a79a0b2ac1248d48461fd84f3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.253/aethyme-v0.8.253-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c5ddd3a3cf6f61900e2de7f02bc8beb00fdba4ccd4fba845e6f92c29827576b"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.253/aethyme-v0.8.253-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32ac8006709371b56e1ae57ab8971ddd2f806fb976828b8e939f9937ab3c1608"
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
