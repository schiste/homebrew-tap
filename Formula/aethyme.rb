# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.227/aethyme-v0.8.227-aarch64-apple-darwin.tar.gz"
      sha256 "ee9042578d9cecbf080218abf08c9cff333246b4658aacb33e594938936a7ec2"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.227/aethyme-v0.8.227-x86_64-apple-darwin.tar.gz"
      sha256 "ffc688ed03945ce457ff0e9eda4d36c0a31fc596e6bd69d644b77cd0c518ce98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.227/aethyme-v0.8.227-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7138479299da02d754fbc22db0e2d151f5af40fcdda1747ad060a0928726c7a"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.227/aethyme-v0.8.227-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23a024af4ba171b691f99805fe4ce7844f94b666cf17e20817fdf8c5789299a4"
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
