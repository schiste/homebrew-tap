# frozen_string_literal: true

# The paired Aethyme router and engine daemon.
class Aethyme < Formula
  desc "Local-first flight control for concurrent AI coding agents"
  homepage "https://github.com/schiste/Aethyme"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.279/aethyme-v0.8.279-aarch64-apple-darwin.tar.gz"
      sha256 "953189fbb7f6af7322c04b9a4d36f6d12d6e777603e19b50dfb14f62524a4e14"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.279/aethyme-v0.8.279-x86_64-apple-darwin.tar.gz"
      sha256 "f4370738f76874db9158ba95a65b84a729a427c95cedc031d412f89accc2ccba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.279/aethyme-v0.8.279-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b94ba44731980b1a5bda81b86c59ab7141573ce6774939fd9d73dfc8dedecedd"
    end

    on_intel do
      url "https://github.com/schiste/Aethyme/releases/download/v0.8.279/aethyme-v0.8.279-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b131eaa742dc2e9b69303155edc500055222dcf573ce1fc3ab69ea6ea372950"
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
