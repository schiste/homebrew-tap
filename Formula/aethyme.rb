# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.272/aethyme-v0.8.272-aarch64-apple-darwin.tar.gz"
      sha256 "6149f2ffb7dac7bb8c4ba3a6258895af153db1bd7f78bacefc7bef39afdc3c8d"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.272/aethyme-v0.8.272-x86_64-apple-darwin.tar.gz"
      sha256 "049595077ec95495c6c4804c282e2b2fdb870bcd4b68338654aacbddf6a62312"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.272/aethyme-v0.8.272-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d99e0a274f0851200d86cd84ed4861eacfb404484794143fd18fbb518d294112"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.272/aethyme-v0.8.272-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d8344c113082e80a2528ff65707ac774b418cec12ef632e5661f642888a03c6e"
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
