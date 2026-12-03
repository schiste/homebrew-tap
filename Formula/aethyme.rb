# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.217/aethyme-v0.8.217-aarch64-apple-darwin.tar.gz"
      sha256 "c6fcb8352ce49d8afed1b24611348e25986f284157ab96e46a4508640c7499fe"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.217/aethyme-v0.8.217-x86_64-apple-darwin.tar.gz"
      sha256 "eced3db2f36d273bc5a151f616cf34dd27f85f44ff05174980beba89a6171ce1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.217/aethyme-v0.8.217-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "945079e755659e99036e8ad0d423d46333bff914ce7b368357e706090bbc54d5"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.217/aethyme-v0.8.217-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0abbe571470ba4a6df1d87ebfdc3ee2996a448b79fcea31939d8252c820c1ee9"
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
