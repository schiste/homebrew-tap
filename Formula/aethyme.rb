# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.223/aethyme-v0.8.223-aarch64-apple-darwin.tar.gz"
      sha256 "6b3e483325aa33e5a4df4484d209c85fc67b32eac3b25de28e8137a8d9c41b5c"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.223/aethyme-v0.8.223-x86_64-apple-darwin.tar.gz"
      sha256 "1b8c20a5ee291a914a58e71bc94ccf3f7e43580e171283c9d64f2da86fcccb04"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.223/aethyme-v0.8.223-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbe8022b9a78db1921fbe2d0b00e84f05081dfb3e4001c16f0e8027db9db71af"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.223/aethyme-v0.8.223-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d66189cb3e03e0d9bf1861a6cd43f473eceb9eab806bff5c626144ab20f4ac9"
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
