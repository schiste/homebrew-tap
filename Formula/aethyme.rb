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
        Aethyme 0.8.292 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.292/aethyme-v0.8.292-aarch64-apple-darwin.tar.gz"
      sha256 "813efaa951fbb106984309e28ffee7f739cd481807f7935dcff7d267d5df3322"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.292/aethyme-v0.8.292-aarch64-apple-darwin.tar.gz"
      sha256 "813efaa951fbb106984309e28ffee7f739cd481807f7935dcff7d267d5df3322"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.292/aethyme-v0.8.292-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c4cc786057a1f27a859bd83f95cd7d843c78e5356cfaec9e6acb61c1c638cd6"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.292/aethyme-v0.8.292-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f15888cd478f089d852304b69de12885097804e1c7cd3a664fd71926e2d72771"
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
