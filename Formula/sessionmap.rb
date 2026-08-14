class Sessionmap < Formula
  desc "Persistent thinking map for parallel AI coding agents"
  homepage "https://github.com/hao-cyber/session-map"
  license "MIT"

  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.6/sessionmap-0.1.0-beta.6-darwin-arm64.tar.gz"
      sha256 "ff0a50f0c49799663160bbd44ddc5d28b7489528b33485573adb24a9043b63bf"
    end

    on_intel do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.6/sessionmap-0.1.0-beta.6-darwin-x86_64.tar.gz"
      sha256 "11150031a230c77e6114a216319cd4571e28c9eaaa5eb75f44b6077d4739169a"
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
