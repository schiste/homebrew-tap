# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.246/aethyme-v0.8.246-aarch64-apple-darwin.tar.gz"
      sha256 "a1d7a6e58448bcaee784516226730226071c8a329fd3a6eb72d9f0a2b88bb759"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.246/aethyme-v0.8.246-x86_64-apple-darwin.tar.gz"
      sha256 "f0e3f9f4b25efe69d92e1e72109778052c8ea7cb7b2e9d63f48eceeef234824c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.246/aethyme-v0.8.246-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3e5b07f388f356f81d55e3e528bf08dc2d0124399390a64dc930f82c696cc2e2"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.246/aethyme-v0.8.246-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e5be4e29d0e06970b719aa298c423fa36bd59baa018e44694f0eb1a7d005745"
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
