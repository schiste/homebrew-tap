# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.287/aethyme-v0.8.287-aarch64-apple-darwin.tar.gz"
      sha256 "16ffa981809cf71f345215b2ca3065f2c7a1a427a03d0b32c08ac119b0aaf1b5"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.287/aethyme-v0.8.287-x86_64-apple-darwin.tar.gz"
      sha256 "ab60b780824669a49a4514e9cc8684e0ce6b5e85728a5d073624f2e3926d96cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.287/aethyme-v0.8.287-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ee8edadefc7ebe1932b21776ee2fb6f00dbe0540b0bae2a0b1de3f774674f70"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.287/aethyme-v0.8.287-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5673bd66c6e86d4e183b1d2317211c068783fb373e28eb06259831888c510258"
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
