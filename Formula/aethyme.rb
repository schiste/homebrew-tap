# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.228/aethyme-v0.8.228-aarch64-apple-darwin.tar.gz"
      sha256 "28e408cbb6e5194fa7616a22d1aa6afc372fc34a9d08446d68c3c796318bd11c"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.228/aethyme-v0.8.228-x86_64-apple-darwin.tar.gz"
      sha256 "953d382405f881b2fdf1c617baebb2d3bd47f2c1c8f6af305d276e867b4847af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.228/aethyme-v0.8.228-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b595a50059e023d2657d624ae63e65e5450041b19a4694a33c9d5034e8acf81e"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.228/aethyme-v0.8.228-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "291dda9068aeafb0a91c1982b44e496ffb0869166ebf7b39d2570d279fc88f2c"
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
