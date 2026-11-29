# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.197/aethyme-v0.8.197-aarch64-apple-darwin.tar.gz"
      sha256 "3fe354fc83ddd9522d0b2c6147d074afacfdefa1a51545d9254b5767201afeac"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.197/aethyme-v0.8.197-x86_64-apple-darwin.tar.gz"
      sha256 "55c5ec12436ab2460a339f873971b8e3dfe4d82fd2c7e8e3eeb771f8878c14d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.197/aethyme-v0.8.197-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b92ef298be4d1439b40c0de84caadef60511da7e91525ac134bb4dfb6f210d5"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.197/aethyme-v0.8.197-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b53986469b19044dc9ebd67e9117458763a170110c0854912453a1af0d156d76"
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
