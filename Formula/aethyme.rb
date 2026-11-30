# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.207/aethyme-v0.8.207-aarch64-apple-darwin.tar.gz"
      sha256 "883e35181a355fa85b4d814ec2a32667c803c2ae9361273d793a8df5ad63000a"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.207/aethyme-v0.8.207-x86_64-apple-darwin.tar.gz"
      sha256 "858d8dbf5fcf6432414be436b8ee96470a34933b42404f71faebd8d347300120"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.207/aethyme-v0.8.207-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c295d059c54a6ffbe32f1144c77b85a0c8391fa28f4a7d633e62d0e726dc50be"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.207/aethyme-v0.8.207-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eadcc6eeb4d36dd147a57f8f1b3dbfe6813f98cdd2c956728c9e9c513256913d"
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
