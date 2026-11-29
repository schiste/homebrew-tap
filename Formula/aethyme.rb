# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.201/aethyme-v0.8.201-aarch64-apple-darwin.tar.gz"
      sha256 "d028e70296181f69c2a98f5d4cc886d7420286f7861ea055e96dcad78a505536"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.201/aethyme-v0.8.201-x86_64-apple-darwin.tar.gz"
      sha256 "825c7bb7ed9f665c95db203ff381c647ab4beede520510adc6e20fd58aa5e04d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.201/aethyme-v0.8.201-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ec3bc46907a1049a14d4cbdd6eae9a4c01abcafb40f5a7a1565166f7d23549b"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.201/aethyme-v0.8.201-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "55fc09ac306c81fce81ebcd4273c93a5f0215a6f421ff979126680c46cf8f5a2"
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
