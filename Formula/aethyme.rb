# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.195/aethyme-v0.8.195-aarch64-apple-darwin.tar.gz"
      sha256 "7a9ce2d23d7202080a24fdf2906822be0ba8f7e472cd34e9875d3633e845523c"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.195/aethyme-v0.8.195-x86_64-apple-darwin.tar.gz"
      sha256 "316058a1606675fdea548a76f51282ac52cd7674e5a7d93323b839869bf08320"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.195/aethyme-v0.8.195-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24b9b394d36805f03505005f9d684f6aa94d432a1567239fc4341ec02675f543"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.195/aethyme-v0.8.195-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4278de11f4b867867088ab1d27758dd7b0b3782a68a405b3139826de56949fb"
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
