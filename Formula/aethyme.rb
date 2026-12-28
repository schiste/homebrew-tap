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
        Aethyme 0.8.295 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.295/aethyme-v0.8.295-aarch64-apple-darwin.tar.gz"
      sha256 "d1a34dd1dafc48908c7a314bda0f075a3a815511defa570f31d31a9949830548"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.295/aethyme-v0.8.295-aarch64-apple-darwin.tar.gz"
      sha256 "d1a34dd1dafc48908c7a314bda0f075a3a815511defa570f31d31a9949830548"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.295/aethyme-v0.8.295-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f58d97ddfe235df8a3bd91ae2d6a9a37cb967aa32a718aa02dc40233e7f8168"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.295/aethyme-v0.8.295-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "298eaf0a39739bb11b5e2e1d6e89391f7bcccc6a9d6459d876ae5da05a3131ac"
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
