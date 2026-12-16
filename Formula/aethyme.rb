# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.263/aethyme-v0.8.263-aarch64-apple-darwin.tar.gz"
      sha256 "b95ebdaeed4212375e7f86730f1add18bea1502ce6ce43520decfeb99e9c0546"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.263/aethyme-v0.8.263-x86_64-apple-darwin.tar.gz"
      sha256 "2ce128b2f9142670f7a6539adb32e82fd0ef8a28f5108c20dd3ef25b521ee87a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.263/aethyme-v0.8.263-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68259686be2680061cb257ba3013eab5c4689fb09f4eae046b320fefeb9350e0"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.263/aethyme-v0.8.263-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ae4efd5b837635efbaf4fb750da0ea28dcd1ed81397091adb86184a9b776b019"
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
