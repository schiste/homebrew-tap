# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.276/aethyme-v0.8.276-aarch64-apple-darwin.tar.gz"
      sha256 "76aa3bf3955631563096d0103f04871ae331924ddf7cd5b25eae40010708e6dc"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.276/aethyme-v0.8.276-x86_64-apple-darwin.tar.gz"
      sha256 "b73784d06a9d40a3bcf0b7dab78bf3625ff162bc0265424fc5b8bb2e2976cfd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.276/aethyme-v0.8.276-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a443038f1bcc2a1d3d3999fe4d1835222de759a34eeceaf6e949990bd6e42b54"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.276/aethyme-v0.8.276-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "618e20d037288e10e033f87183360792b33893937717d6fc4cb078563540d92f"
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
