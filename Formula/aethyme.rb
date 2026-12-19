# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.274/aethyme-v0.8.274-aarch64-apple-darwin.tar.gz"
      sha256 "a2628abfd336e9c8d590a9d3eb001d15ce70be8f269a8166f4a88afe8f46db45"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.274/aethyme-v0.8.274-x86_64-apple-darwin.tar.gz"
      sha256 "ec4d1cd2708a21fb64a43f80df3cd75ecbe25a07398db89d3ec54fa037c08c50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.274/aethyme-v0.8.274-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35efea681c2c8197434e67e413e56ca48c463a0780782ca8806fb274d2db98c2"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.274/aethyme-v0.8.274-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6fda5c5d849dd4eb4279209c5b500997fe638edaab4b49bfd799fcc08ad391c7"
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
