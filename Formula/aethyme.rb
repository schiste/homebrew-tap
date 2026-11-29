# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.198/aethyme-v0.8.198-aarch64-apple-darwin.tar.gz"
      sha256 "fcf7c73efcaf523a24fa7be8a10f8f9b968272f4bc3bb2d48a24ae919c2c3b45"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.198/aethyme-v0.8.198-x86_64-apple-darwin.tar.gz"
      sha256 "dabecdf14e6ed014f45049c953058f7ca0f015dd52941555431a468559e6ba94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.198/aethyme-v0.8.198-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d861c6c438d1f7a131ff04656a7b4f09f13c7b14afd2ad715d0f3e6fe84b3b3"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.198/aethyme-v0.8.198-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b8d88489c01610f33101ab651c2ab2b61cdb903fb5af8bd7909b8b979cd30ed"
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
