# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.204/aethyme-v0.8.204-aarch64-apple-darwin.tar.gz"
      sha256 "2d5b732533e0c66c722d1d1e4ee9d6144034ad904de502a304bfd11582953e64"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.204/aethyme-v0.8.204-x86_64-apple-darwin.tar.gz"
      sha256 "3306c920a7d8f73cd81a999066bcec233a8d5b89754e07df8621587323698b89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.204/aethyme-v0.8.204-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62219a22379ab4584e393f02a8d24085e642172478bab9c34f7c64c4aa387f41"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.204/aethyme-v0.8.204-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04e9ed1cb9fd789026185132bf38406ddae24a5bcc0068f4cbd0c3e09f3071da"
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
