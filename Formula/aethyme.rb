# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.219/aethyme-v0.8.219-aarch64-apple-darwin.tar.gz"
      sha256 "c0418c321ed0b98741b12824774e862752e47f1d77b1c57a19826301b79e218b"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.219/aethyme-v0.8.219-x86_64-apple-darwin.tar.gz"
      sha256 "6e33f345061c672438707ee7ccd37d4308683506e2ea4ef47bfe2cf2c5a5c83a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.219/aethyme-v0.8.219-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e20fc55943db6ca432cd8166f79b929dbb9a7a51dcd84573d4266d72003d9b6"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.219/aethyme-v0.8.219-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3052588da2fe3827633370931bdb6eb595022fc11066e725d360d6bb06efb7f"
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
