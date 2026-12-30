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
        Aethyme 0.8.299 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.299/aethyme-v0.8.299-aarch64-apple-darwin.tar.gz"
      sha256 "22398ab37c76afbd0ac2e6578d687d126978f9fd040d69c89386dcb3a26ec97e"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.299/aethyme-v0.8.299-aarch64-apple-darwin.tar.gz"
      sha256 "22398ab37c76afbd0ac2e6578d687d126978f9fd040d69c89386dcb3a26ec97e"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.299/aethyme-v0.8.299-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ab655c0c045254bbedbe2f5a35f771a2763748cb068cfba0d191deb7eb00979"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.299/aethyme-v0.8.299-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83b22e4c16cbde7d5b8ae497fc9430ba739147186698471a9dd8400e04bf6aad"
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
