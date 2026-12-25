class Paddock < Formula
  desc "Paddock host: runs coding agents for a Paddock account on this computer"
  homepage "https://paddock.astroafamado.com"
  version "1.0.1"

  bottle do
    root_url "https://github.com/AstroAfamadoLda/homebrew-paddock-host/releases/download/v1.0.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "27ca25ac6bc79f8bc7b87ca3607a6710b4d01568225ea6b30c5a02c9a423e90e"
  end

  depends_on "minisign"

  on_macos do
    on_arm do
      url "https://github.com/AstroAfamadoLda/homebrew-paddock-host/releases/download/v1.0.1/paddock-host-1.0.1-darwin-arm64.tar.gz"
      sha256 "24ac82ca8ed6584bb346728e91ba3f96deacb4ccecbaad97b757d3aba3fc378a"
    end
    on_intel do
    end
  end
  on_linux do
    on_arm do
    end
    on_intel do
    end
  end

  def install
    libexec.install Dir["*"]
    (bin/"paddock").write_env_script libexec/"scripts/paddock", PADDOCK_HOME: opt_libexec
  end

  def caveats
    <<~EOS
      Connect this computer with the key from the Account screen:
        paddock connect <key>
      After brew upgrade, move the host to the new version:
        paddock restart
      Connect Claude Code on this computer to the host, for every client:
        paddock mcp
    EOS
  end

  test do
    assert_match "paddock 1.0.1", shell_output("#{bin}/paddock version")
  end
end
