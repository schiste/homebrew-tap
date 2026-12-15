# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.257/aethyme-v0.8.257-aarch64-apple-darwin.tar.gz"
      sha256 "524568a53aeb4b5973507ee9bc6ca660640657d5c580e8d1dd15504b3141c838"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.257/aethyme-v0.8.257-x86_64-apple-darwin.tar.gz"
      sha256 "1b20dcaf221f91c7e75d78943e9ebe9c3a9b249ae2aadee345133fd9dc4638eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.257/aethyme-v0.8.257-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fd8bfc047bf613d6932cd38dd48c26eaf680b93ccc6067319990e094f43106d9"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.257/aethyme-v0.8.257-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ebb3e3146e445795f491ab4eb1a6ee80491dc3c18b861466b8207b0722a947c4"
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
