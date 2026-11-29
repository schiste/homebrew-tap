# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.200/aethyme-v0.8.200-aarch64-apple-darwin.tar.gz"
      sha256 "107817dfc8fdc877db3410005772332987ea1d4b37775272979da8dc011b6b18"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.200/aethyme-v0.8.200-x86_64-apple-darwin.tar.gz"
      sha256 "11d8d389ab5b30b12e032cf41dc4368aab6b8abe8e6541a3e786f2c346f3538c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.200/aethyme-v0.8.200-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0612bc294a6e5ab3542a887b2975060835ff737d0c4ac0b375a2b60b07a3fcea"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.200/aethyme-v0.8.200-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "950e851de122b207d22be95b990759a5dc5c9a6168e1b64af77cfe6241d4f185"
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
