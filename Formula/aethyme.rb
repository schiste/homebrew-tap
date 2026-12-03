# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.216/aethyme-v0.8.216-aarch64-apple-darwin.tar.gz"
      sha256 "d292b249c9ccd3f06274d95becbb8ac221ec53bd8435909a6f16e9c08cc84c37"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.216/aethyme-v0.8.216-x86_64-apple-darwin.tar.gz"
      sha256 "b4e86074cd9710324a84b9d773df45e99dfdf4f5f9cffbc4424c2460fbfb067a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.216/aethyme-v0.8.216-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "288635351cb5e055c05a6b80ded31578a3cd5b0dcbdc61e5c03078635f9cd2e6"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.216/aethyme-v0.8.216-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b89a11c4c24c9ed5b24b6cffb83e7da9129e22f215516a81910b69f0550a5d6d"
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
