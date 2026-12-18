# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.270/aethyme-v0.8.270-aarch64-apple-darwin.tar.gz"
      sha256 "9a48d8dcc74fe8ee47c533bb3074364b9c04bcefa269c2b62c94d3d68347fbbc"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.270/aethyme-v0.8.270-x86_64-apple-darwin.tar.gz"
      sha256 "cabc511260d5012c0e2f38b83ea4869aa39ca0a99866bb64dda165dbe2e6ff1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.270/aethyme-v0.8.270-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59b295fc153bf451425cbd198b16adc606321926cc93963480db104fcd04fac9"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.270/aethyme-v0.8.270-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba5a2a4d664b3e139ef93559f4359d86b5548b5963597065e07e97882e8dd7b8"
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
