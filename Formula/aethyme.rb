# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.237/aethyme-v0.8.237-aarch64-apple-darwin.tar.gz"
      sha256 "3c1d0efa870011a7a18dee668dc92da0f5c2f81a5b9cfad004b398705a9b186c"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.237/aethyme-v0.8.237-x86_64-apple-darwin.tar.gz"
      sha256 "2527c8019d6582605ac4cd556a84c38899fb86280553fe2d1915aa7f7828f2a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.237/aethyme-v0.8.237-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8581694d55c8cc01d8e47d2f46aa41815debdb80922496db186c3346255661f5"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.237/aethyme-v0.8.237-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2d8c837f3dae4efc48819b8406dd1a9cf8a0a1b951250ad977113d0b73614ef"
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
