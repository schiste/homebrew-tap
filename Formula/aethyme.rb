# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.277/aethyme-v0.8.277-aarch64-apple-darwin.tar.gz"
      sha256 "7797aa24e7af37b4afb346135e3590f76d3ce296fcf01da8650fa00446c08825"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.277/aethyme-v0.8.277-x86_64-apple-darwin.tar.gz"
      sha256 "7c701c145eeefe304b044c318f862c5f03e12dab3bd096475a9c8cedb43f2b47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.277/aethyme-v0.8.277-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49930b0e39755da1cccc59236dc8108f2316cb044f904dfc85f5ebc5f558e59f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.277/aethyme-v0.8.277-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65eff2d8c907d41f609acb8b16063b7f6fca689ce6765d1262615c46ccafb781"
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
