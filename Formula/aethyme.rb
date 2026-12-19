# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.278/aethyme-v0.8.278-aarch64-apple-darwin.tar.gz"
      sha256 "3ef4f397f8d708bead597f0e0910baeb66bed5bdf156e0fba79d0c97d82b0462"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.278/aethyme-v0.8.278-x86_64-apple-darwin.tar.gz"
      sha256 "78662145fd3100da783058c27e18c9972409be5b320e5534c20698d111c1bf55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.278/aethyme-v0.8.278-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc42d43ef9f3c03133c367214de568a0c49ec88b43094c675b21c2d394b4c750"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.278/aethyme-v0.8.278-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "81837fa38f7d7a1476104b3f55615d878cc491d9ae5937366f000713cd31a87e"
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
