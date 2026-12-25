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
        Aethyme 0.8.291 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.291/aethyme-v0.8.291-aarch64-apple-darwin.tar.gz"
      sha256 "6746a127ddb6f828c102a3a82de03108c0b9d04b788bc5a9054d7cfaba9e1804"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.291/aethyme-v0.8.291-aarch64-apple-darwin.tar.gz"
      sha256 "6746a127ddb6f828c102a3a82de03108c0b9d04b788bc5a9054d7cfaba9e1804"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.291/aethyme-v0.8.291-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7982e87b308eaa83e0265310c861b332103473de9cd94da7f19a9f03e72ec62c"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.291/aethyme-v0.8.291-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef99b076d716fadcfa8cd30bf9e673a56f4853592ed95604b0f12d25355dbe9b"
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
