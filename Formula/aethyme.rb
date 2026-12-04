# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.221/aethyme-v0.8.221-aarch64-apple-darwin.tar.gz"
      sha256 "44ab9f259942cc3f003bf302c43747362fbec1d288dafb1ddbc05f76b105a097"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.221/aethyme-v0.8.221-x86_64-apple-darwin.tar.gz"
      sha256 "a650585a51ddaeb8503b8064085e42edb72ecae1ea77a81dbab054f9ee8c88b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.221/aethyme-v0.8.221-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7213d4ecb34e06c9d43d5859429aea91920c94d25ccdd48190d41c26d2742b3"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.221/aethyme-v0.8.221-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dbb74b6e19b69c7d04d7d39d741e4964d57535babf1a11f16060b375ae177292"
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
