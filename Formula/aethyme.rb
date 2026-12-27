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
        Aethyme 0.8.293 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.293/aethyme-v0.8.293-aarch64-apple-darwin.tar.gz"
      sha256 "05dcd62c58be0d1ec521272df3fa34e3f50dda623ea36ac7afad42ebf26dcfff"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.293/aethyme-v0.8.293-aarch64-apple-darwin.tar.gz"
      sha256 "05dcd62c58be0d1ec521272df3fa34e3f50dda623ea36ac7afad42ebf26dcfff"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.293/aethyme-v0.8.293-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1344a44ec0243dc004654c012b2fae393da1812926da4081a4ab8cfd46edd949"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.293/aethyme-v0.8.293-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f91cc01fa42a5ddde919eee47455b7300775700fa6ffdaa46ac823976f48f094"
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
