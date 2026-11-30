# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.208/aethyme-v0.8.208-aarch64-apple-darwin.tar.gz"
      sha256 "454c3b481408922f91034ff97f1557da9da0200f9abe3c49454dc4d351076fe2"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.208/aethyme-v0.8.208-x86_64-apple-darwin.tar.gz"
      sha256 "86778e7d005956da6419232931402d9494529a0fbd02f90fe8bd1a7954b74508"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.208/aethyme-v0.8.208-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "378d35afb2878e289b85c4f4e9a480f93d75b9d6fb0f843f6f09bcaf3860f002"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.208/aethyme-v0.8.208-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "367627836dcea3ccaa2b995d648d629c60e9a279eb97f8fedb171dffc6d92163"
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
