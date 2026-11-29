# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.196/aethyme-v0.8.196-aarch64-apple-darwin.tar.gz"
      sha256 "24b052797db50d9b19afc19f66a767f59ab40436bdd0cb66345504ccda64a2e8"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.196/aethyme-v0.8.196-x86_64-apple-darwin.tar.gz"
      sha256 "fb8d24d94217b251dc748450f1f56c0cecd5513d16fc4b0b1f47e7a38239d46c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.196/aethyme-v0.8.196-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40dd5633fb024f2eb520fefa8b9572ccfa7e5f65be56ed125e91f7f2e53f9b06"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.196/aethyme-v0.8.196-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "953ac29a45e4a306c58af3e60f6991fbe570623e75da334d303877122eed2257"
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
