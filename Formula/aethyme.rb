# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.240/aethyme-v0.8.240-aarch64-apple-darwin.tar.gz"
      sha256 "05e51736c08d3ec88c9289c1430c80c211d18bade4dd1df8ec68d91a7214e4bc"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.240/aethyme-v0.8.240-x86_64-apple-darwin.tar.gz"
      sha256 "c10b35dcf117ef63f1628200cad56aab25f132b3f894263c8fbc994015e334ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.240/aethyme-v0.8.240-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46741cdadc23c58d07f46d78c8f75970d86f8d620b53956e2e458d442ab7a9ae"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.240/aethyme-v0.8.240-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b4bd0ad04c911a31903cc581c94445193341883718f9ea22893d186a90b46a6"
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
