# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.194/aethyme-v0.8.194-aarch64-apple-darwin.tar.gz"
      sha256 "42d6bc1d6cdce1888d37cd5975313b33846aa6c349c99a81c0b7f0839e7f51dd"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.194/aethyme-v0.8.194-x86_64-apple-darwin.tar.gz"
      sha256 "2eabde1d7122860e26de26f82efddc1ef4cc93b30dbd2f156f6fc1da50b1ec5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.194/aethyme-v0.8.194-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0304999b5dabe70ccad54f6b02fcf9bb2a6a57d28716f6389669f437241bf08a"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.194/aethyme-v0.8.194-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5da0dbc77cfbd58b62858060335857beb21ea8ba6e84b7f229276b7408a09037"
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
