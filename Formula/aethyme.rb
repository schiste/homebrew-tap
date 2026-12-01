# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.211/aethyme-v0.8.211-aarch64-apple-darwin.tar.gz"
      sha256 "f36e9c371f2feeac6f8a47b9766b3b93c52800759e7bb109f70ae05e543375fb"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.211/aethyme-v0.8.211-x86_64-apple-darwin.tar.gz"
      sha256 "fb6e746c9195bb4e65fd5238a73127c1d1b28bed394caafdeacd13704c4170e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.211/aethyme-v0.8.211-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04442d9e542a24af166119b6645b587812dd482c80460cbfcbe7fe44f466e3cd"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.211/aethyme-v0.8.211-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c3b27d73fdfe8005084d6e6d5ebf15f656038f47558f226099f7c46bfa19207"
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
