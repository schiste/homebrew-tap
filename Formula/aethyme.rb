# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.249/aethyme-v0.8.249-aarch64-apple-darwin.tar.gz"
      sha256 "f9dc1523180e47721c79767feacd463fcdf90824f3875cb03e1a84be028490c1"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.249/aethyme-v0.8.249-x86_64-apple-darwin.tar.gz"
      sha256 "02a41d2467ae0a54974090e96f88e20c9c93cb58af72d74e8a098d8539541eaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.249/aethyme-v0.8.249-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74289d49d64a8c6dc89cf5bd7d1e236eccf7f09eef5162a89efdf48e1457552e"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.249/aethyme-v0.8.249-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e08f60341e11efdb93adc79b9faa58af3a78f0d919de7a8d5f46f6533a69c3a6"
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
