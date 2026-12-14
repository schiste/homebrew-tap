# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.255/aethyme-v0.8.255-aarch64-apple-darwin.tar.gz"
      sha256 "95dafcc255f9590db594c3eebee28969664d56331b750bbf67a688f6a40d78ad"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.255/aethyme-v0.8.255-x86_64-apple-darwin.tar.gz"
      sha256 "806b09d3a7a0c996398ff510f42b9a4746bc05651e5d850ad4aef9a7a3ba0b02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.255/aethyme-v0.8.255-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d90588b5f93730f02f0a998f023a6a50cdf9ea14c5698a86876d3fef80e4281e"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.255/aethyme-v0.8.255-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33ee48156720518534abafb84d2c355ff06f2fbe45ff5970de9c4f18e59b6298"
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
