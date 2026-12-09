# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.239/aethyme-v0.8.239-aarch64-apple-darwin.tar.gz"
      sha256 "db02abe0d7264c087822b77e2ed147bc011909edbe0e8eaf850a2a7f68ec4691"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.239/aethyme-v0.8.239-x86_64-apple-darwin.tar.gz"
      sha256 "714d36b62adb21897626133f43240a6062b120f55d1af737a661ec4ceeaca406"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.239/aethyme-v0.8.239-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1727eb84582d2f58598858c7367a112c816a6cf3c2821e9dc3016e89cdf9f08"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.239/aethyme-v0.8.239-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f4dcebe5431ab49dd925970d8c05972b6c7b80936b3099e13e1a460c1764bef"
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
