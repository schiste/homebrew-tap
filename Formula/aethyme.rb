# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.267/aethyme-v0.8.267-aarch64-apple-darwin.tar.gz"
      sha256 "2f2efc2e8df1735df55483a068ff01c8e3472b8ae05a2f8e0e6cd44bfa21d742"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.267/aethyme-v0.8.267-x86_64-apple-darwin.tar.gz"
      sha256 "44750878c1f76f5af1dc9edd8b7e5c73f2c6806aaa3edaf7c4843c62f755fc4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.267/aethyme-v0.8.267-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "93a458178567698ae0ff9086d0fb84a03d6343ff8ee5923c72e79fd80262bebe"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.267/aethyme-v0.8.267-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "212ded6fd33c1870eb5981ce7b21f63149d8b8cb2efdb6823b95f0d1ed35c11c"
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
