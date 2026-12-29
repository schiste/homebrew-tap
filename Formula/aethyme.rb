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
        Aethyme 0.8.298 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.298/aethyme-v0.8.298-aarch64-apple-darwin.tar.gz"
      sha256 "4a263a182991b4a35dbe0c3269e4e16545eb02319de5946dea67ce462a69f2b2"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.298/aethyme-v0.8.298-aarch64-apple-darwin.tar.gz"
      sha256 "4a263a182991b4a35dbe0c3269e4e16545eb02319de5946dea67ce462a69f2b2"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.298/aethyme-v0.8.298-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1056d6e2dd4ccbca1184047682b5dd94271be09c5c751ffc930b2587df7a8fe9"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.298/aethyme-v0.8.298-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1821962eb53deca2d1b540978598059f2c1e764c67b44c260b76c3a3e93736ab"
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
