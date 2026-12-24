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
        Aethyme 0.8.290 has no build for Intel Macs: 0.8.288 is the last version with one.
        An installed version keeps working (`brew pin aethyme` stops upgrade attempts).
        To run a newer one, build from source in a clone of https://github.com/schiste/Aethyme:
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-cli
          cargo install --locked --path packages/aethyme/rust/crates/aethyme-engine
      EOS
    end
  end

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.290/aethyme-v0.8.290-aarch64-apple-darwin.tar.gz"
      sha256 "223637f9d70506981699c1b0afbde8515f252c9d48aef534c44e8ed8ea8e03b8"
    end

    # A formula needs a URL on every platform; nothing is fetched from this one.
    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.290/aethyme-v0.8.290-aarch64-apple-darwin.tar.gz"
      sha256 "223637f9d70506981699c1b0afbde8515f252c9d48aef534c44e8ed8ea8e03b8"

      depends_on IntelMacEnded
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.290/aethyme-v0.8.290-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f49a06df550acfb56575f02c5979041a643603e8934d91831f22523106d16b9"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.290/aethyme-v0.8.290-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20259804d076cbaa2274549b86ce65fedff4f7b77810c36f9a01095663c7e381"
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
