class WayfinderMcp < Formula
  desc "MCP server exposing Archives of Nethys PF2e / SF2e data to LLM tools"
  homepage "https://github.com/jhheider/wayfinder"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/jhheider/wayfinder/releases/download/v0.3.0/wayfinder-mcp-macos-aarch64.tar.gz"
      sha256 "5ac2017984ea34f190346f8cfa67f3cbcbc00bfe458c17b401d31bb4c86c6e55"
    end
    on_intel do
      url "https://github.com/jhheider/wayfinder/releases/download/v0.3.0/wayfinder-mcp-macos-x86_64.tar.gz"
      sha256 "8f88cab921cd101aefca49d36e364c9a113b7419b89b7ec870889e66ff19b452"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jhheider/wayfinder/releases/download/v0.3.0/wayfinder-mcp-linux-aarch64.tar.gz"
      sha256 "1a69f7190adab60dacefe68cb41e6341e61b0aae47b79338987acd76ecfc31ec"
    end
    on_intel do
      url "https://github.com/jhheider/wayfinder/releases/download/v0.3.0/wayfinder-mcp-linux-x86_64.tar.gz"
      sha256 "434c474a0fa0d9c87185b5c32c04c325d0d09bf8ef29781bf254d43cb5dd27ea"
    end
  end

  def install
    bin.install "wayfinder-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wayfinder-mcp --version")
  end
end
