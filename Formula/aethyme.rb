# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.210/aethyme-v0.8.210-aarch64-apple-darwin.tar.gz"
      sha256 "d1432bb35b511f263c3959735fe09a6fdc8a0d4b4502120d699100aca237829e"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.210/aethyme-v0.8.210-x86_64-apple-darwin.tar.gz"
      sha256 "fbe45e8767ab48e9faae2edfaa829598dcba458d2221f4891dfe73ec5b4c6fe5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.210/aethyme-v0.8.210-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f8d9df93c285ddb5ec4598adda1497de7c130dad40970b9a77f20421f6004fa"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.210/aethyme-v0.8.210-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77253ddad68e45c1821e52f68f96870907cbe9e8ba461ef0590228034209f666"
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
