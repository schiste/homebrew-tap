# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.203/aethyme-v0.8.203-aarch64-apple-darwin.tar.gz"
      sha256 "57f51e46bfb30cdd08c6ec1d7aaefba4fe8eec55652ce0ccf9ef6aee7f270f39"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.203/aethyme-v0.8.203-x86_64-apple-darwin.tar.gz"
      sha256 "05c82719d46fd20304422520e9c7ac3568f0e2cfc172f0ccbd58d2674bc9ed98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.203/aethyme-v0.8.203-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e0e2f1526957930861f9eb76a1237946a9aa81c032a341f270c5e31f5405494"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.203/aethyme-v0.8.203-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68b962ffa363c1ab2ba564be9a93496ac5676f6c49d9500803ab39a4049a377a"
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
