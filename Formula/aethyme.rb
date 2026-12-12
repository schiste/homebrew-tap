# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.243/aethyme-v0.8.243-aarch64-apple-darwin.tar.gz"
      sha256 "7d52c50d185ac51a17b12eacc541ebdbbcc76b5e808c557d9c9f02d4cb64d1c5"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.243/aethyme-v0.8.243-x86_64-apple-darwin.tar.gz"
      sha256 "43a791c6192869fae2961991c938fe95bd1f708c4f97126cbfb0bb6970be18ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.243/aethyme-v0.8.243-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ea55e2fbdb32883b68c53175421822c9e3915ead5ad3cd631e1f6eedebf7a6b"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.243/aethyme-v0.8.243-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71e40797ad90a71fe835adf0909adc11ca35e817d1c2bcf71350b97afa054fae"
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
