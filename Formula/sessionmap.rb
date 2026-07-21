class Sessionmap < Formula
  desc "Persistent thinking map for parallel AI coding agents"
  homepage "https://github.com/hao-cyber/session-map"
  license "MIT"

  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.3/sessionmap-0.1.0-beta.3-darwin-arm64.tar.gz"
      sha256 "d0311455791d4abeb6b1a807c0eee3ad7ca7c7822a58b06e4fcd2b484ed235b5"
    end

    on_intel do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.3/sessionmap-0.1.0-beta.3-darwin-x86_64.tar.gz"
      sha256 "d3056152d46faa75bcbcd90238b5576878a267f364e011da1d865fb8ec9ab7b8"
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
