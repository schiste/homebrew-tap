# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.241/aethyme-v0.8.241-aarch64-apple-darwin.tar.gz"
      sha256 "43a8ebde7359eaa3bfba1daf22eae46f7710e4d323b3ab2e47ea6d82ff32f013"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.241/aethyme-v0.8.241-x86_64-apple-darwin.tar.gz"
      sha256 "3eab66440d41ca2b0c06e8afd4ba29beca656afcf7189341e216c7ce338508f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.241/aethyme-v0.8.241-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb4c43ea5f30250277692372d63e3354fdc25c242bb0ef5fb6779ead95dc9185"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.241/aethyme-v0.8.241-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96308d0676c47ed5015dc4b002eaee4eb96b10f7975b256800aa4ae7d705adc1"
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
