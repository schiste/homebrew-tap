# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.251/aethyme-v0.8.251-aarch64-apple-darwin.tar.gz"
      sha256 "848c9f9492ad3b64b2a131ea1cfe8b63424b250946ab09d6531f4bbf0796a0cc"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.251/aethyme-v0.8.251-x86_64-apple-darwin.tar.gz"
      sha256 "f96f6ed6ac58e7ff9fc017bb98782b72cefb04d289c5b88c7f013b9de28244ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.251/aethyme-v0.8.251-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7305602c0a8d26f29497192d6032f48f9dd52788f50d8a4074501549e8c307fb"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.251/aethyme-v0.8.251-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69d1c285fc3515c2fef4d1fce7d0d6cac81832554b50f2938c4869fca806d626"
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
