class Tfscope < Formula
  desc "Interactive TUI for exploring Terraform/OpenTofu plans, state, and blast radius"
  homepage "https://github.com/Gidraff/tfscope"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Gidraff/tfscope/releases/download/v0.2.1/tfscope-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "c23c86cf52bb09ac47ecb8d3c9fb9e4c41e93939ed56e2ee8c398a83c170e04d"
    else
      url "https://github.com/Gidraff/tfscope/releases/download/v0.2.1/tfscope-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "ee3c524ea17ade9da7704899e94b9c168d755ad9dd0c650b3ca93968c4efba53"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Gidraff/tfscope/releases/download/v0.2.1/tfscope-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b038ce4823d7160391d9309d24b04678f5fe543b4957850b863c74bc72696252"
    else
      url "https://github.com/Gidraff/tfscope/releases/download/v0.2.1/tfscope-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f5403bed4882861852719b5606a7e1bdf21de605fb80ac233c5f76a5edf507d"
    end
  end

  def install
    bin.install "tfscope"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfscope --version")
  end
end
