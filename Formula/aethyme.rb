# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.225/aethyme-v0.8.225-aarch64-apple-darwin.tar.gz"
      sha256 "3887dea01bde32f3d51978e1d259cf9ef30d0855c37d69a223414bf852e7ed51"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.225/aethyme-v0.8.225-x86_64-apple-darwin.tar.gz"
      sha256 "889527a3855b72a6d1ac205e4e0e08e073ea8720c4fbc8576046217c117274bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.225/aethyme-v0.8.225-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e7877bf393cb28c522266a015276e6a9a42ef06877ab61e3efa2cd1d5d55830"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.225/aethyme-v0.8.225-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c4579a1c50e2cd6b1d400e69ddc1e0d8861c93d0c2022c7a571b761f80ad708"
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
