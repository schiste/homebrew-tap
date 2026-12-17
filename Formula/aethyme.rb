# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.264/aethyme-v0.8.264-aarch64-apple-darwin.tar.gz"
      sha256 "8bd3f3102dbd6615425831f57fc88974ea22b1ae0cb6706e2f3db55209b10f3e"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.264/aethyme-v0.8.264-x86_64-apple-darwin.tar.gz"
      sha256 "22a3fa3e76905f88ea3d80786db217645e9e3dad607d5aac98717fba8ed46879"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.264/aethyme-v0.8.264-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24064a758613ec3717135fe31d66a27a56d1c620b6aef49daece7540cc41fd23"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.264/aethyme-v0.8.264-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1248a18161401e5b925e0aaf08060ff82e31e943e931ab74925cc2d44f6dea8"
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
