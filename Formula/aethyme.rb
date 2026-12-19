# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.273/aethyme-v0.8.273-aarch64-apple-darwin.tar.gz"
      sha256 "c7a727ea95ed4b33aae8b306effb8a14fc0fe30ef059ff2d60ed48f8ecbd52a9"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.273/aethyme-v0.8.273-x86_64-apple-darwin.tar.gz"
      sha256 "c60e9de8359dcd06bebafd634244f1717cb4645237c6464530a8e53fa8b44306"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.273/aethyme-v0.8.273-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b428ee6ccff2e84d82b240ea7b3b6012ba569ab5cbc06a1821a8b2d0aec57ca"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.273/aethyme-v0.8.273-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f00fa53fc959b3759fe5f58221108b2473a76b726112f994fdde33495e22ca35"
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
