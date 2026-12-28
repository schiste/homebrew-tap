# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  # Intel Macs: brew refuses before it downloads anything.
  class IntelMacEnded < Requirement
    fatal true
    satisfy(build_env: false) { false }

    def message
      <<~EOS
        Aethyme 0.8.296 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.296/aethyme-v0.8.296-aarch64-apple-darwin.tar.gz"
      sha256 "5f75db5a709161ba45d5ff14feba23e5a7446713d747ecc886a6d191ba842298"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.296/aethyme-v0.8.296-aarch64-apple-darwin.tar.gz"
      sha256 "5f75db5a709161ba45d5ff14feba23e5a7446713d747ecc886a6d191ba842298"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.296/aethyme-v0.8.296-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a762ad57eac8ca84e6bb7458631f1f7d1b99cb941c8482e1b5203dc3a15d139"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.296/aethyme-v0.8.296-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4810b763b36dda2c476a63fea7499e9c81f908512024c13bb4d4edcc7d69fd89"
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
