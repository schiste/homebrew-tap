# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.275/aethyme-v0.8.275-aarch64-apple-darwin.tar.gz"
      sha256 "e206095738455ae333c4eb909390a7a70ad863dc028a3a61fcb0e5377f70c900"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.275/aethyme-v0.8.275-x86_64-apple-darwin.tar.gz"
      sha256 "3e800a3f0380f0ad81a0d0b55603762c4cde28afe1f602ec9d06caa3a0a46a71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.275/aethyme-v0.8.275-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61b110d8861cc5b974db0a34cd6aac66aed0c460dee1135fb27f5e257bbbb642"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.275/aethyme-v0.8.275-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9eaab2d661f82093dbd33f7df8e104a539d48cced559dfce317f1b40312d18f3"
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
