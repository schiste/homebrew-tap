# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.214/aethyme-v0.8.214-aarch64-apple-darwin.tar.gz"
      sha256 "7c44dff72316470b109d736a3565aae56878ad71426719160f3b4282f24f53b8"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.214/aethyme-v0.8.214-x86_64-apple-darwin.tar.gz"
      sha256 "7dc07c48fa21069f551d032b004d82d0793c9edf2aec991ad04f7553c9bf9f44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.214/aethyme-v0.8.214-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d795424a175e68baa1f6c270bedef79f894780a41fc26f01b5406b89dcacfd6"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.214/aethyme-v0.8.214-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "796be756102e05205d8902c498ac3f5c2d984fc33adfa145cdfeb1768120df6b"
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
