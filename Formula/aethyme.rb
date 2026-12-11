# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.242/aethyme-v0.8.242-aarch64-apple-darwin.tar.gz"
      sha256 "673fd431c04e78dbbbae63d8ee4fc6461b3ab267caddf0ca8b485c6d5aa2a86f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.242/aethyme-v0.8.242-x86_64-apple-darwin.tar.gz"
      sha256 "afa1442859f5a4f67c718552a891a1cb559503951d81bb3326bac9760ee1df10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.242/aethyme-v0.8.242-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39a909e62c1b6ac8b4632a388199880bdfc3577ea84840e6551e2a621cc09fb4"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.242/aethyme-v0.8.242-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28dd980f0db9e4a9f8de70fa0e15e911c9d1638f9ac535045593aaeef871e176"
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
