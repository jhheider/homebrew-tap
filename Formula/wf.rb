class Wf < Formula
  desc "Search and browse Pathfinder 2e / Starfinder 2e data from Archives of Nethys"
  homepage "https://github.com/jhheider/wayfinder"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/jhheider/wayfinder/releases/download/v0.3.0/wf-macos-aarch64.tar.gz"
      sha256 "775cce05f5a4e701766caad1e7b384a65d36b8554132d6683275cec4fa2140ec"
    end
    on_intel do
      url "https://github.com/jhheider/wayfinder/releases/download/v0.3.0/wf-macos-x86_64.tar.gz"
      sha256 "903cff400864262b20b3efdb34c72e4079bdaca722356bc138e49c056f2130f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jhheider/wayfinder/releases/download/v0.3.0/wf-linux-aarch64.tar.gz"
      sha256 "74c313d644c8e179c82811776d921a8fdad2c341cb4140488499b0c9f9d07364"
    end
    on_intel do
      url "https://github.com/jhheider/wayfinder/releases/download/v0.3.0/wf-linux-x86_64.tar.gz"
      sha256 "50d0f89fce6f6cf7cc6819016dd9370ce645c666abab944fa95a41db99a86417"
    end
  end

  # The release tarball bundles the binary plus the generated man page and shell
  # completions (clap_mangen / clap_complete), so nothing is built here.
  def install
    bin.install "wf"
    man1.install "wf.1"
    bash_completion.install "wf.bash" => "wf"
    zsh_completion.install "wf.zsh" => "_wf"
    fish_completion.install "wf.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wf --version")
    # `categories` needs no network for its help/usage surface.
    assert_match "Categories", shell_output("#{bin}/wf categories 2>&1", 0)
  end
end
