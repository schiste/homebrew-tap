# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.245/aethyme-v0.8.245-aarch64-apple-darwin.tar.gz"
      sha256 "176a1e686244d7d969c5b76f1948a7972386c9d4eb3e414517397657e445013f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.245/aethyme-v0.8.245-x86_64-apple-darwin.tar.gz"
      sha256 "4243358d5907653b462e00141e357c1c2ef26b943cef11457797ba7a50f4c0f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.245/aethyme-v0.8.245-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5606fabe2799f2e91e14a8893a34b277b0dc7ec6fe80c9c3f9dab4c239068f4d"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.245/aethyme-v0.8.245-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad057248541bb62ff94676d0849acc43701e9d3ab9f28f2ee2535b8fcd4a6095"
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
