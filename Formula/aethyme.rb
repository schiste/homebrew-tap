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
        Aethyme 0.8.302 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.302/aethyme-v0.8.302-aarch64-apple-darwin.tar.gz"
      sha256 "a1d40fc26d36c57ee7dc4c68ac8a5fef66086f2f0fedafecb3e0ca7a3e673b36"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.302/aethyme-v0.8.302-aarch64-apple-darwin.tar.gz"
      sha256 "a1d40fc26d36c57ee7dc4c68ac8a5fef66086f2f0fedafecb3e0ca7a3e673b36"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.302/aethyme-v0.8.302-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e4d93924fe7fb78169ed4f51efd7dea1bf933cf3f576a7175e8e6e74a274ee36"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.302/aethyme-v0.8.302-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8b18b7ada25f9e321007b26b95a9e8f908fa68be6da7f12fb144887de1539732"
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
