class KennForge < Formula
  desc "Local maintainer console for pull requests, issues, reviews, and workspaces"
  homepage "https://github.com/kenn-io/forge"
  version "0.9.0"
  license "MIT"

  depends_on "git"
  depends_on "tmux"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/forge/releases/download/v0.9.0/forge_0.9.0_darwin_amd64.tar.gz"
      sha256 "f6ae52e9a609bf4096aafd80c1cc7091aa800db9e268e4323ff9028cc0876d58"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/forge/releases/download/v0.9.0/forge_0.9.0_darwin_arm64.tar.gz"
      sha256 "bdf02da96d48f3a38fd8a68c2e46b9ec2c407867d94c6c95dd28f9dc99635431"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kenn-io/forge/releases/download/v0.9.0/forge_0.9.0_linux_amd64.tar.gz"
      sha256 "ce2fc461ef611f76519c02366b8987bf5b168d38a61f1046c9b29957bed929aa"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kenn-io/forge/releases/download/v0.9.0/forge_0.9.0_linux_arm64.tar.gz"
      sha256 "f6dacebe6d77375c166df7d868df4570d722c7e5acb1dbbc38fbc166a2274303"
    end
  end

  def install
    bin.install "kenn-forge"
  end

  test do
    assert_match "kenn-forge v#{version}", shell_output("#{bin}/kenn-forge version")
  end
end
