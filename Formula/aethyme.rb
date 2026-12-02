# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.213/aethyme-v0.8.213-aarch64-apple-darwin.tar.gz"
      sha256 "19ec4e41d42baeaed3bd41b14be317852824c4e28d39719d8b91885e0d343e25"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.213/aethyme-v0.8.213-x86_64-apple-darwin.tar.gz"
      sha256 "c5a1f9b9eaff87d1dea245c4d8751b859f48cc85d208d8ae5bfdd470908a782d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.213/aethyme-v0.8.213-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d2e6891c9a3b8a6109c11aff474c6633abb5fe952fca54ac0cf0a5c16c405f61"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.213/aethyme-v0.8.213-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26a329d0200eeff267d28984e02096d8d90fbda7389fe36bced620186ad8e01c"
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
