# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.259/aethyme-v0.8.259-aarch64-apple-darwin.tar.gz"
      sha256 "088837fe54ef455d81b02f95e387eb87cbd62ad8ffbd817e03edc6257fce5834"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.259/aethyme-v0.8.259-x86_64-apple-darwin.tar.gz"
      sha256 "f881e8d90264088260fbfd7e4079d1bac1d7be7fc46bd3f1101a2fd4b19b6587"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.259/aethyme-v0.8.259-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8fa9fc6a9b13fc9031fff379d533d13f72d0ba7ad48745df6b6e3b8f5885e63"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.259/aethyme-v0.8.259-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7707ebe4c0940fe6b7011589358cc35e6e666a0546af8334f7f4aa9da03c6858"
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
