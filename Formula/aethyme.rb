# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.193/aethyme-v0.8.193-aarch64-apple-darwin.tar.gz"
      sha256 "8928a70c6c8fdd7f03b26eb371baebb2289b1ebdda04e3f7c8ddeca7e5c83365"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.193/aethyme-v0.8.193-x86_64-apple-darwin.tar.gz"
      sha256 "7b9da9b56d06f9c2e33589484a632643f4c2775344d7777f9c28f443b01cc776"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.193/aethyme-v0.8.193-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79b030455042dd9b4e0ea8632e612813589297d7c709489cb9334ca85b23ebe6"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.193/aethyme-v0.8.193-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d32f8a97aad75fdbe3fa2096ab51941b36f2be5c3f78e7c092207f0f87c9c7a2"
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
