# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.215/aethyme-v0.8.215-aarch64-apple-darwin.tar.gz"
      sha256 "8a06a2f85ce748e8aac8875f752beb3dd8ee18c550c565de6cc444e7df28a2be"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.215/aethyme-v0.8.215-x86_64-apple-darwin.tar.gz"
      sha256 "c6ab974b5d6cde96b5fbdb3f3ddc94636f8e1084a2b312aaf2d2c907be01633a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.215/aethyme-v0.8.215-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "386920614852abb34186425e399753a7121d23c6e60619dcf9b698c4e1ac25ef"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.215/aethyme-v0.8.215-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eca15081fdeea1955e11ed43279fe18cb47bbb313b0acebc4ab338d771ee282f"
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
