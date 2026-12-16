# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.262/aethyme-v0.8.262-aarch64-apple-darwin.tar.gz"
      sha256 "2d80e31e771b9ac9ffe18df1e95f0af7921e8e7b3de5df47df49f570f27b8342"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.262/aethyme-v0.8.262-x86_64-apple-darwin.tar.gz"
      sha256 "ff651ea6ef76ebff42631062510b3fe324f05de84b549cf7df22c607118dac9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.262/aethyme-v0.8.262-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a53b861d004dacb7db12942669fb9ef0d01f3655b4d5f6b1bb91b418f661581"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.262/aethyme-v0.8.262-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab3f06f4c6a5c74dac0bd081fdb5bf68a10ce04be95c1083fdda44f167ec3f4a"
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
