# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.271/aethyme-v0.8.271-aarch64-apple-darwin.tar.gz"
      sha256 "a70c5c52541fc32bfd6d6691bba912e6186fcf9b289b5c4db00d3f171e5a3b9f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.271/aethyme-v0.8.271-x86_64-apple-darwin.tar.gz"
      sha256 "2aefc650062a8b1a8d73e49a58ac1c423adbc17e099f3a74e3c7e66cd2391272"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.271/aethyme-v0.8.271-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dba03d095fef29ac0c7864a9f5878162b6bd9357975096a121545cd9a5e1cda8"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.271/aethyme-v0.8.271-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cb09c71d11bc4fd3801ab74ad4b36f5cc03adc1e2449587435b8c9b5dcdd3d4"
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
