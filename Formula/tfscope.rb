class Tfscope < Formula
  desc "Interactive TUI for exploring Terraform/OpenTofu plans, state, and blast radius"
  homepage "https://github.com{{ github.repository }}"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com{{ github.repository }}/releases/download/v0.1.1/tfscope-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "801e1bba0ea8c995330b23a4cffcd80ce106f56c79f19fe174f4f8ff18f4934b"
    else
      url "https://github.com{{ github.repository }}/releases/download/v0.1.1/tfscope-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "1fe4c26a09659a4162759603b417db8a361f7974a22463de81e961ad47d56ade"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com{{ github.repository }}/releases/download/v0.1.1/tfscope-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2a28041bd32015fcf5a9c5b841e8623183b4f88702d7b5ccaa5a71809a84f88"
    else
      url "https://github.com{{ github.repository }}/releases/download/v0.1.1/tfscope-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e15bf61cb62432f994d0386013d00d0262a99c79480e47790c55c7cec6b43dd"
    end
  end

  def install
    bin.install "tfscope"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfscope --version")
  end
end
