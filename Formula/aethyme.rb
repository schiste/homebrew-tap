# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.231/aethyme-v0.8.231-aarch64-apple-darwin.tar.gz"
      sha256 "727d7e118d8e9670d60572baf8140ad971aef7b4ebc8aff5f66e522950e59450"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.231/aethyme-v0.8.231-x86_64-apple-darwin.tar.gz"
      sha256 "6d9d6485cbaa399b6de5349c88e4ef25e107e825c8ad196e2d04acce198fed78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.231/aethyme-v0.8.231-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59e7fabc4c2c3eff5fc9e217c4d633dfa4b3779c7fe47da85e42d7d27ebd76bc"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.231/aethyme-v0.8.231-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b720072740d5bdb4911905b88bf9be3cc4f70218ca5c7bc85401c52cd941a603"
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
