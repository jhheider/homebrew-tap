class Edikt < Formula
  desc "Lossless, format-preserving editor for JSONC, TOML, YAML, KDL, INI, and .env"
  homepage "https://github.com/jhheider/edikt"
  version "0.10.0"
  license any_of: ["MIT", "Apache-2.0"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/jhheider/edikt/releases/download/v0.10.0/edikt-macos-aarch64.tar.gz"
      sha256 "0a760e472a54f35209894e453e1394201085f1d812b72bc55fb96066339942b4"
    end
    on_intel do
      url "https://github.com/jhheider/edikt/releases/download/v0.10.0/edikt-macos-x86_64.tar.gz"
      sha256 "6bf099609497a971eefd785f1d30567cfb548af5f4efe9f7ed6565eff3718145"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jhheider/edikt/releases/download/v0.10.0/edikt-linux-aarch64.tar.gz"
      sha256 "bebbf4d1191c363ac858cf5f8ab644ce27e0f64cf91f5c87788ea101a6e1185a"
    end
    on_intel do
      url "https://github.com/jhheider/edikt/releases/download/v0.10.0/edikt-linux-x86_64.tar.gz"
      sha256 "703fe11f2afc267340d091a9b085759fcbd94147f5f0a2416c164f662eff2d6b"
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
