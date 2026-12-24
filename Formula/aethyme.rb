# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.288/aethyme-v0.8.288-aarch64-apple-darwin.tar.gz"
      sha256 "3263020aefc2bcc50d33b744ef826cc5e37505c98eecf8ebf85077aacd4110d7"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.288/aethyme-v0.8.288-x86_64-apple-darwin.tar.gz"
      sha256 "c55ecb04c014f9bef0347de5f7e69ab7a6d72e29d6ca4eb6c4ae7dfa2b4a725a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.288/aethyme-v0.8.288-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b56440ef4caa219385bb7a03138eec1485c97071f0bab4a1749e572d7314c646"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.288/aethyme-v0.8.288-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f527a66523b5e4cab9726d004fe6024a58c4f506c2aa2a7bba0d6f94d6e6e628"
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
