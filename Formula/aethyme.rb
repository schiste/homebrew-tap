# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.286/aethyme-v0.8.286-aarch64-apple-darwin.tar.gz"
      sha256 "d89b6284d16c2539fd97f14a90fc0e4fe1ba19ab14ba65720c55ad0887ff2789"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.286/aethyme-v0.8.286-x86_64-apple-darwin.tar.gz"
      sha256 "30cdf1f75e5a1b525ad4676e59c46d67f9023f94a054dfd5ac7701c439b59750"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.286/aethyme-v0.8.286-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "031005be8c2991969b02abf0f454f620b90be693f7f7d9baba15856388557e03"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.286/aethyme-v0.8.286-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f67db5f771871beb5421787d5dccefbd2fc05432a3294a4b73029be5a3116462"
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
