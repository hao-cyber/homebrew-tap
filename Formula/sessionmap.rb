class Sessionmap < Formula
  desc "Persistent thinking map for parallel AI coding agents"
  homepage "https://github.com/hao-cyber/session-map"
  license "MIT"

  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.4/sessionmap-0.1.0-beta.4-darwin-arm64.tar.gz"
      sha256 "8fb0d15baaa7896cef4d42b1eddf7a908056af7aea8c553cc1886ec6ee41791c"
    end

    on_intel do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.4/sessionmap-0.1.0-beta.4-darwin-x86_64.tar.gz"
      sha256 "7d0af1913565eb11901eabb10da233c5bd51423a31e517cb807d6be12c71cd91"
    end
  end

  def install
    bin.install "sessionmap"
    pkgshare.install "LICENSE", "README.md", "THIRD_PARTY_NOTICES.md", "third-party-licenses"
  end

  def caveats
    <<~EOS
      Install or repair the user service after installation or upgrade:
        sessionmap install

      Then open SessionMap with:
        sessionmap open
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessionmap --version")
  end
end
