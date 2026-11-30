# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.206/aethyme-v0.8.206-aarch64-apple-darwin.tar.gz"
      sha256 "16556e4d3023e02fbbc999a3916fdae5d778366c6401bcebc257dd842b3f2e59"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.206/aethyme-v0.8.206-x86_64-apple-darwin.tar.gz"
      sha256 "5f666cffd0cac0c0bab296d3500db683b29c48a6e03f3ebaa0ec28a71fe252d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.206/aethyme-v0.8.206-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43d88e7e0baee4db874d28d28f6132a02aaddc85208515a6de86c7161cc5e786"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.206/aethyme-v0.8.206-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3cc86d0b38f1f00f3a3a452483ee0cd9467712b1066a4f8ca128714ca47c7bea"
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
