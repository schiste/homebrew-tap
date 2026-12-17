# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.266/aethyme-v0.8.266-aarch64-apple-darwin.tar.gz"
      sha256 "df3b473201a1d539b0776e898859400f9bb30b44c413d1f2e330a895eeea4c72"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.266/aethyme-v0.8.266-x86_64-apple-darwin.tar.gz"
      sha256 "55856e2828d6b131404251f0ce5994eafb99b7e16e9424f78eb5e2092618974d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.266/aethyme-v0.8.266-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "250d524acb037fd84f7407ddf1f5deaef637c4eb288b1d59223f5feb0586fc23"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.266/aethyme-v0.8.266-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9fd8c8579384dc7daeda4ad4ee936f9ec4bddd32874c5872b60ef17be9ce303"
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
