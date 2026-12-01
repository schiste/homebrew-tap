# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.212/aethyme-v0.8.212-aarch64-apple-darwin.tar.gz"
      sha256 "c756f3b62948dd3be5db4f618db7d0b7f1d3ae259121d539cb6167177b4f436c"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.212/aethyme-v0.8.212-x86_64-apple-darwin.tar.gz"
      sha256 "2955ea3a37f5023f3f5fc400429681344714a49adb78b4b0ca5958484f7f61e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.212/aethyme-v0.8.212-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bae99d2e23f30afec52e76f99dcb82fcc1222af04f35fb599f012b9d9d32a4a5"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.212/aethyme-v0.8.212-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83adbfca24ed4b91ce388945672e1f3b9caa9680cb8a51367e801f8dddfab3db"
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
