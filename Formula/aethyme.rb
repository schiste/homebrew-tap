# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.281/aethyme-v0.8.281-aarch64-apple-darwin.tar.gz"
      sha256 "6eef35d30c3e9f053d6d6484ecabbc5addf6ccff800cc364e896a362e34f70f7"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.281/aethyme-v0.8.281-x86_64-apple-darwin.tar.gz"
      sha256 "8d4243b2bfaa01edbf740475b1ba3facaa908dc66828a5f8ecb44b8d939fc30a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.281/aethyme-v0.8.281-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2030b76789d4b56475035e25a89e9d396664a31a08c8d27516221f3feec6e0ec"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.281/aethyme-v0.8.281-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e13377e28fdfec670c41b06e76379c279be9b0e41c4ab39c608a5a90faab9cb8"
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
