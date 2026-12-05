# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.226/aethyme-v0.8.226-aarch64-apple-darwin.tar.gz"
      sha256 "a95f79a17b85559bb7b8f51def1527ada2dc8c16bce124140d3a713335b9f416"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.226/aethyme-v0.8.226-x86_64-apple-darwin.tar.gz"
      sha256 "9515b60212c8c44e059a1fdac8bc86c733b19f36fec7f0a7524b73ace4c7c294"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.226/aethyme-v0.8.226-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1290f0f504411f77ebd8c7574d52ebbc24303bac167303d604ee53dadf3004d8"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.226/aethyme-v0.8.226-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "72dfab95a2c95605d56e5f90f1db00b760be9b98abdc7960b18a0e0038203445"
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
