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
        Aethyme 0.8.300 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.300/aethyme-v0.8.300-aarch64-apple-darwin.tar.gz"
      sha256 "3d6db53d9852a4994a9ab3e0ad557060e81a4ba66c0e8645d8b395dc1a6f9493"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.300/aethyme-v0.8.300-aarch64-apple-darwin.tar.gz"
      sha256 "3d6db53d9852a4994a9ab3e0ad557060e81a4ba66c0e8645d8b395dc1a6f9493"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.300/aethyme-v0.8.300-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e85eb0520d4c8327a6c7fc805855f66f5840eb14fd90421d73fe8bcdb5466fb"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.300/aethyme-v0.8.300-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55086fd5267a7c93f6936282a5db737c6f2f561bde8b65111cc8dc2a744177f5"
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
