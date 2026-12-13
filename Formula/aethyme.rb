# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.247/aethyme-v0.8.247-aarch64-apple-darwin.tar.gz"
      sha256 "5bbdb09f687b0cd5b998445a0c0acae42dfff807f2beb32bb33982bf7318f247"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.247/aethyme-v0.8.247-x86_64-apple-darwin.tar.gz"
      sha256 "38101662c78859bb4b8f030781a009e8bd090ea62ef7516e5a4c7e7ffe6d7145"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.247/aethyme-v0.8.247-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7ab7742e9671cc7f218a47e4bf1014a1ffbe57436a1cfa92879a07e307d82df"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.247/aethyme-v0.8.247-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f0d627319d51df814a32e56237a296f7f0aa5197eb9dd92dcf3db600f9f0110"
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
