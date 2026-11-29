# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.199/aethyme-v0.8.199-aarch64-apple-darwin.tar.gz"
      sha256 "4b95292a408d347cf4eb76f117d62ae78d6bfb7f9f62f35188bb859880dafd49"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.199/aethyme-v0.8.199-x86_64-apple-darwin.tar.gz"
      sha256 "cf529bc9ac4effb9c7b8d81fef0102ba0eedfd952fcc1190e4e2871c6fb5add3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.199/aethyme-v0.8.199-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ae234f799893cb8cf77944c221f82f856b691bb7c80d05ee4c82ab8450d9d9d"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.199/aethyme-v0.8.199-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0655f6b99dda5809e42585bc9621886f61e9df5b98c67070f7b7873679e8c202"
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
