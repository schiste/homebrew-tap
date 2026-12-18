# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.268/aethyme-v0.8.268-aarch64-apple-darwin.tar.gz"
      sha256 "9d3694c5193dde1a1c04209edc668bb881cfe849a5c13447c6aadb0ff039d92a"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.268/aethyme-v0.8.268-x86_64-apple-darwin.tar.gz"
      sha256 "2593db263ade85282ce35560f151469a9340721e8fc933e1d69a3e456d125f9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.268/aethyme-v0.8.268-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd22b77e857407938489f58f8cc5339d97ee7cd6350f60cd3646aa7250b18bcd"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.268/aethyme-v0.8.268-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93ffe998327e95044a052bb4ed10e87d38785ae7db55fb0336871496db9fc2ad"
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
