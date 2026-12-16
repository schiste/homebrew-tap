# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.260/aethyme-v0.8.260-aarch64-apple-darwin.tar.gz"
      sha256 "16193151d9407d4c72a0af9a3c7aa8792e78388d4bcd87bb88c550054a290585"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.260/aethyme-v0.8.260-x86_64-apple-darwin.tar.gz"
      sha256 "e47f9fee5935c90633c744ec7439e044ec7f47aedae92242669af657eb5a46a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.260/aethyme-v0.8.260-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "132e79299046876ccbf42bd5a9e6df6b9553e88ab0207b603d43dc0015aa3ec6"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.260/aethyme-v0.8.260-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81147649a8d21a2cd4ff6849078437a1b2a0e88deb4a747956eae974dc2d6a42"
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
