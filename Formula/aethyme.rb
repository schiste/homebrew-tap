# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.258/aethyme-v0.8.258-aarch64-apple-darwin.tar.gz"
      sha256 "54beec9bd6df1aa44de95e496ba1d20fd97a8c38b989fee64e2cc0c4fe2c831e"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.258/aethyme-v0.8.258-x86_64-apple-darwin.tar.gz"
      sha256 "8408e3c4d8597d80efaac74de1bc05fb5e726e1366a0d6d90e1ea56b043b6ca0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.258/aethyme-v0.8.258-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f07bebb84b21295ae22f66acf1e5adbb619dcc58bfe06ddd81894211b07da7b7"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.258/aethyme-v0.8.258-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c2fe8bf543f1ff71f2e5cfed95b7d669d25545a7d9cc70d210830635a535b8d"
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
