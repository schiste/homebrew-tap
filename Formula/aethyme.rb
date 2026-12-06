# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.229/aethyme-v0.8.229-aarch64-apple-darwin.tar.gz"
      sha256 "1f0b3653d9072b6aece06df26a75e6abac832969b7deb12a91c9e2e797d0e370"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.229/aethyme-v0.8.229-x86_64-apple-darwin.tar.gz"
      sha256 "e32941271d3f799b5973e46144c7a0bbcaf5c75163ebd7b6a8975d8c020963bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.229/aethyme-v0.8.229-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd1f516585fcf42478d25c48465eb3e26c179cabf6f220f7fca2a9484f0b8a47"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.229/aethyme-v0.8.229-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6fcb4e8075322e32f2ba19758d451370e49d42025de9048905a7eb00657d0e0"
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
