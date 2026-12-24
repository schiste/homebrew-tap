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
        Aethyme 0.8.289 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.289/aethyme-v0.8.289-aarch64-apple-darwin.tar.gz"
      sha256 "66f5dd588c502c34b3841d979a5c3bf3ba45353db44cbdfe2949ed8370ec54dd"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.289/aethyme-v0.8.289-aarch64-apple-darwin.tar.gz"
      sha256 "66f5dd588c502c34b3841d979a5c3bf3ba45353db44cbdfe2949ed8370ec54dd"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.289/aethyme-v0.8.289-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "795ded86c87b0ac0345b35d9cfa43b5bf991099d0bd89d518de7da10f5992fb1"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.289/aethyme-v0.8.289-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7e9c681eb828723acf18d45a1fbf3c3262a0dbb68cac1593f9d608e45150b4e"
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
