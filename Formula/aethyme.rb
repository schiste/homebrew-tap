# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.235/aethyme-v0.8.235-aarch64-apple-darwin.tar.gz"
      sha256 "4d08589b025e605a1c342c5316a3fdd1be98f45693eac8d50a12d0be7966fe5e"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.235/aethyme-v0.8.235-x86_64-apple-darwin.tar.gz"
      sha256 "b6b558986e60bdec8dbd976a9224d7e360ff11d7a857e86fa69e051c9b200ef4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.235/aethyme-v0.8.235-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af9a2606eef3ad7cdf52fd87f9bf9d048e4179b304908b64afd41bdcbc82f870"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.235/aethyme-v0.8.235-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b38348331646299f535e42c59b9357c173a7b8f07d33daa428d192bf2cb7ce14"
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
