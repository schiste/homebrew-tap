# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.261/aethyme-v0.8.261-aarch64-apple-darwin.tar.gz"
      sha256 "0108883f050ec56c865619fdd1c20022be3f95174a8e49cbc3433d8622f1f388"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.261/aethyme-v0.8.261-x86_64-apple-darwin.tar.gz"
      sha256 "9771775109a78d571faaac95e19f346e21945d05e9664eb0885a1c2d377c035b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.261/aethyme-v0.8.261-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8055c5758c2d45cd896c78dc3d4dce684c966a4442ec63d47fda90b492aaa00f"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.261/aethyme-v0.8.261-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8904673eb8ec88c9291729fecbcf477298268fa34931a5256ddbb67aa4e6a9d"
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
