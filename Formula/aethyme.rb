# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.250/aethyme-v0.8.250-aarch64-apple-darwin.tar.gz"
      sha256 "f3884a6a9cf041ad8bb4172ba9a9bb360afa885c749c918e063fb38e5d54c11f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.250/aethyme-v0.8.250-x86_64-apple-darwin.tar.gz"
      sha256 "2d70d2a4483c6d659c2ea6c433efa2d04c672fba92b4bc0c8b049a5fd0946c71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.250/aethyme-v0.8.250-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c27799a9a3e0851a40f2a8f0ca8532573cbd54c1d8da85a2021df0b22f86dde5"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.250/aethyme-v0.8.250-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "398d09a0445609ad4744b4aa6f8a744ee394cab6fd16335b892a71b544174db3"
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
