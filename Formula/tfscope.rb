class Tfscope < Formula
  desc "Interactive TUI for exploring Terraform/OpenTofu plans, state, and blast radius"
  homepage "https://github.com/Gidraff/tfscope"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Gidraff/tfscope/releases/download/v0.2.0/tfscope-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "b65110c681fc0258f648a694d56b6d81e9c5dded4650fd5bb8e8199622c93ea4"
    else
      url "https://github.com/Gidraff/tfscope/releases/download/v0.2.0/tfscope-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "45d47843066d8536a867476a8846eb37c18dad1bbafafa39c27a7533d2c80170"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Gidraff/tfscope/releases/download/v0.2.0/tfscope-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8199927daf4f5c3163f21f08b28d717e0c68f7e08833b2517e1bbe869d646a39"
    else
      url "https://github.com/Gidraff/tfscope/releases/download/v0.2.0/tfscope-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b8f43b217ed00a4ee9cd21d5d7ddf35fb6b76a289cd819ceaea46a5ea7cbdcea"
    end
  end

  def install
    bin.install "tfscope"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tfscope --version")
  end
end
