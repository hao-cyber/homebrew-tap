class Sessionmap < Formula
  desc "Persistent thinking map for parallel AI coding agents"
  homepage "https://github.com/hao-cyber/session-map"
  license "MIT"

  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.5/sessionmap-0.1.0-beta.5-darwin-arm64.tar.gz"
      sha256 "be47c12b391094d33164e80724847e0993c7918ea289e94f98aa18ae0297648e"
    end

    on_intel do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.5/sessionmap-0.1.0-beta.5-darwin-x86_64.tar.gz"
      sha256 "1f9dc4517463aff1b065aa1a480ee3fa408060da13612300f345493ae98e7d56"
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
