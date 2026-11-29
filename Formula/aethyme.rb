# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.202/aethyme-v0.8.202-aarch64-apple-darwin.tar.gz"
      sha256 "f01940bbf060fdbf035001cd9ef3821a3cb9d1db2bd51728e329dcb9067626f0"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.202/aethyme-v0.8.202-x86_64-apple-darwin.tar.gz"
      sha256 "5c5a3f389828f9b0a9821c5cf1654f1f5e23ce717f22d66864d46b1b6b1c6d80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.202/aethyme-v0.8.202-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51d7d85edb5bd9ce144d1be12829387fc7a387e0166e645f916cabfc213b8040"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.202/aethyme-v0.8.202-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "145894da8e9878943fd7492f90dec55574a8803c1e471fccd25a70bd8625d1a8"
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
