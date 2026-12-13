# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.244/aethyme-v0.8.244-aarch64-apple-darwin.tar.gz"
      sha256 "8bbf8c7c74ee9e4d0820b93ab61bf2a52bf73c426c8d81ac9ccc43e4998644d3"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.244/aethyme-v0.8.244-x86_64-apple-darwin.tar.gz"
      sha256 "3172b94990096adc0a5dfa67b3a7082b9d09e07053312de919164c30ade881cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.244/aethyme-v0.8.244-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd2d547edfbad612edfb1daa47e66e7c00c530fe4617fba4852b7e29043af2b2"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.244/aethyme-v0.8.244-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97d2053048c9b12cba2c802248658b7cce72632d56c755f9777fb8776d0fdf9d"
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
