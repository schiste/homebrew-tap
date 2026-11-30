# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.205/aethyme-v0.8.205-aarch64-apple-darwin.tar.gz"
      sha256 "76d1df47eb65249e5fe03de5b3f55234cec01589e3db36cff7e85acc25af265e"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.205/aethyme-v0.8.205-x86_64-apple-darwin.tar.gz"
      sha256 "a7e944b1d2b4dc40044a53b36ab2b1411c9201a3a5d0f6037f450f7d0ccfb765"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.205/aethyme-v0.8.205-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "326d2454ad9ffef28160789fc32188562c2e61844b613b9c6ecff4c265ed366f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.205/aethyme-v0.8.205-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "036ec9f9bd51b926fe5b69e6245effa57e4c61b5c4535a74ad9b72b58673f544"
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
