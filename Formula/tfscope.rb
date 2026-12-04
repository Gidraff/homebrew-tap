class Tfscope < Formula
  desc "Interactive TUI for exploring Terraform/OpenTofu plans, state, and blast radius"
  homepage "https://github.com/Gidraff/tfscope"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Gidraff/tfscope/releases/download/v0.1.3/tfscope-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "bf413a14214e5e35ec1cf5a91056c8209a191f96197b6db0a54be63d037f2989"
    else
      url "https://github.com/Gidraff/tfscope/releases/download/v0.1.3/tfscope-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "7aedccd2377a8e1b3a0b004e36c380feb03fdf1d39179698847a423420953f58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Gidraff/tfscope/releases/download/v0.1.3/tfscope-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f65a48fd13b777fd9920df00bcdc2886b6da4374cd82a2e1ae57b27662ab99be"
    else
      url "https://github.com/Gidraff/tfscope/releases/download/v0.1.3/tfscope-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7782577e9a71ef1dfd4c14f2b9cdd009ea6ca122a5061ee93fa7ff56a71a19d4"
    end
  end

  def install
    bin.install "tfscope"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfscope --version")
  end
end
