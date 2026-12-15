# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.256/aethyme-v0.8.256-aarch64-apple-darwin.tar.gz"
      sha256 "793634f42f6abde8afdeeb6328249b921e222201f676ad57ba64c596649f1492"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.256/aethyme-v0.8.256-x86_64-apple-darwin.tar.gz"
      sha256 "6678aa8cb884e777b89e42ac0f28abe8fbab4ab7c27e494a6b5625643ffde1ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.256/aethyme-v0.8.256-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39635feefff326a01a76a3e73265b69f26c9f3c65a996b955c15df7b9513866f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.256/aethyme-v0.8.256-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f7132f8d64de4d84b2505afb525d464b4a422201852c7dc342f2684fc07c1c0"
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
