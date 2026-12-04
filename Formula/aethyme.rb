# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.222/aethyme-v0.8.222-aarch64-apple-darwin.tar.gz"
      sha256 "da619a71a96b81d1cb22dae02abc3411b784ab837f26c60d6053615c16b06b8b"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.222/aethyme-v0.8.222-x86_64-apple-darwin.tar.gz"
      sha256 "572e9f95dcd6b7b5dc75d499f901f4d52669e1a04b22032198e5e8c7dad1ead4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.222/aethyme-v0.8.222-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "968f46fe1fd61aeb54399fff925ed5560aa6b878156204899cdd2dc7eca49304"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.222/aethyme-v0.8.222-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ffec672313158663f42c3d0ad8a58e1f93a192c97a16c7cb94ddbf09489d3794"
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
