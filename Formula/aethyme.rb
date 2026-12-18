# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.269/aethyme-v0.8.269-aarch64-apple-darwin.tar.gz"
      sha256 "e62e9f4dd143691e19c93a74ee79c26499d8983cd5e3d76b4a9f4c5a819a063d"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.269/aethyme-v0.8.269-x86_64-apple-darwin.tar.gz"
      sha256 "31b6995f1072ccfe689b78c1cae3aded5376fbd4785a15e6a7c98b4ad5148cec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.269/aethyme-v0.8.269-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82b530172432296bb0487df6393f8d3424652586c71b992a4b58e7ac680c94b9"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.269/aethyme-v0.8.269-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9324a41f4189ca8f9bb3749ff84cd31007abff963c5f710d5810534a1f83cf3"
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
