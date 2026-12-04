# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.220/aethyme-v0.8.220-aarch64-apple-darwin.tar.gz"
      sha256 "eb5aed192cf2a7e314d713d95f546cc11b7cb3295185dda8e7b4ef8a02c1c61c"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.220/aethyme-v0.8.220-x86_64-apple-darwin.tar.gz"
      sha256 "6b93663d702509abd409835567b4ed15eb11f32741313385e1ecec03b15e4b43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.220/aethyme-v0.8.220-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9fec8430f4337925da78f51f345df5765442d7ed32badc121809c3acb6df50a"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.220/aethyme-v0.8.220-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87e709fabfa156749f55df981791bfba0731876403d89f18e5eb7c1071554ba9"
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
