# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.224/aethyme-v0.8.224-aarch64-apple-darwin.tar.gz"
      sha256 "590401157573898d8069faad8ec1476d9f52e7cf6341360742218c53d4f060d0"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.224/aethyme-v0.8.224-x86_64-apple-darwin.tar.gz"
      sha256 "e0c719eab1c2d2b52dcf52499f82152bb48a28c2c0f217cc821a583f0b16f85d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.224/aethyme-v0.8.224-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "953d51bc6528a5ed4a843eda5bdd03115a47f7328a2710725f94adca33b56387"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.224/aethyme-v0.8.224-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "54e1d139dfa0c03306477f46582e246ce154e00d8b72bb47be01089f84012de1"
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
