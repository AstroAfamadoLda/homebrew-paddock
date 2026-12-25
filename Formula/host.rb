class Host < Formula
  desc "Paddock host: runs coding agents for a Paddock account on this computer"
  homepage "https://paddock.astroafamado.com"
  version "1.0.12"

  bottle do
    root_url "https://github.com/AstroAfamadoLda/homebrew-paddock/releases/download/v1.0.12"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "090420c9edbd89c1fcb9750b8a6f2ab4a4994a0f729926748ef95737e93e6ca6"
  end

  depends_on "minisign"

  on_macos do
    on_arm do
      url "https://github.com/AstroAfamadoLda/homebrew-paddock/releases/download/v1.0.12/paddock-host-1.0.12-darwin-arm64.tar.gz"
      sha256 "b0935c8bef83d2ba8fbe56a7b37993a3f8b1cc07877cc8316e5b4bec5fb36466"
    end
    on_intel do
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/AstroAfamadoLda/homebrew-paddock/releases/download/v1.0.12/paddock-host-1.0.12-linux-arm64.tar.gz"
      sha256 "b712f3a667613401d0d845055e7b5bb6d8b113b8cc95ece10cc7faa18df13869"
    end
    on_intel do
      url "https://github.com/AstroAfamadoLda/homebrew-paddock/releases/download/v1.0.12/paddock-host-1.0.12-linux-x64.tar.gz"
      sha256 "2e263fcf2043591d69fb1ecffd1b0787b96047a5bf73ab218dc8c6a8790cae92"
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
    assert_match "paddock 1.0.12", shell_output("#{bin}/paddock version")
  end
end
