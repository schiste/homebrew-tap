# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.209/aethyme-v0.8.209-aarch64-apple-darwin.tar.gz"
      sha256 "fdbe6e83894627a70346e9c68abfe933fa3418152c973077c2c530f41fdb3ea4"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.209/aethyme-v0.8.209-x86_64-apple-darwin.tar.gz"
      sha256 "77d109fc9ceb830d603d937142e430eb63e8b4186a225e3acc6384f90cebd4f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.209/aethyme-v0.8.209-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35bf70c84c61e5979d2f178013f8684c764974ec3289df43d2d36734b5a96497"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.209/aethyme-v0.8.209-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6aee0505f5b03ef319d81b43d3010c7e8747739f7807394608ebc24bd9d5b7d5"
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
