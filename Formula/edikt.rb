class Edikt < Formula
  desc "Lossless, format-preserving editor for JSONC, TOML, YAML, KDL, INI, and .env"
  homepage "https://github.com/jhheider/edikt"
  version "0.10.1"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/jhheider/edikt/releases/download/v0.10.1/edikt-macos-aarch64.tar.gz"
      sha256 "70b1751cd23a47afab914f629c510a50c0c321c86377dc4fd3fe8ec2263a3890"
    end
    on_intel do
      url "https://github.com/jhheider/edikt/releases/download/v0.10.1/edikt-macos-x86_64.tar.gz"
      sha256 "5215121d06d029112f8c4b6a446a9c6f62713040c4a5c2c11430e36f1b8621c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jhheider/edikt/releases/download/v0.10.1/edikt-linux-aarch64.tar.gz"
      sha256 "df1ae7ef8c17d8852709686d53bd75f3a0ea9cad1c31f5e53f721188e5e39bcb"
    end
    on_intel do
      url "https://github.com/jhheider/edikt/releases/download/v0.10.1/edikt-linux-x86_64.tar.gz"
      sha256 "69808164b0f666bba9e696c7cac93c495f82af33329eb46436a3a8e650238844"
    end
  end

  # The release tarball bundles the binary plus the generated man page and shell
  # completions (clap_mangen / clap_complete), so nothing is built here.
  def install
    bin.install "edikt"
    man1.install "edikt.1"
    bash_completion.install "edikt.bash" => "edikt"
    zsh_completion.install "edikt.zsh" => "_edikt"
    fish_completion.install "edikt.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/edikt --version")

    # Query a scalar (stdin needs an explicit format).
    assert_equal "1\n", pipe_output("#{bin}/edikt -t json .a", "{\"a\":1}")

    # The whole point: a lossless in-place edit keeps comments and layout.
    (testpath/"c.jsonc").write <<~JSONC
      {
        // keep me
        "port": 8080,
      }
    JSONC
    system bin/"edikt", "-i", ".port = 9090", testpath/"c.jsonc"
    assert_match "// keep me", (testpath/"c.jsonc").read
    assert_match "9090", (testpath/"c.jsonc").read
  end
end
