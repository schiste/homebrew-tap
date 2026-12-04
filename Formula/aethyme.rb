# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.218/aethyme-v0.8.218-aarch64-apple-darwin.tar.gz"
      sha256 "8a0e6b6a04ec9e68c2b288085c35509fc06f2d4593da23d6253316dcb4a7cf48"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.218/aethyme-v0.8.218-x86_64-apple-darwin.tar.gz"
      sha256 "434652f7245fcd7e5f327cdd979aec43de09053df84440dc273485504bbe08e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.218/aethyme-v0.8.218-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9e28c1b477d264932c33fef539350553c0ead8a953bf4c96228a4faed6386be"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.218/aethyme-v0.8.218-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f7ee45ea518325317b943277c6e28ac1c0a8931c6b7a205394718249b6b534d"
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
