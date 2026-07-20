class Sessionmap < Formula
  desc "Persistent thinking map for parallel AI coding agents"
  homepage "https://github.com/hao-cyber/session-map"
  version "0.1.0-beta.2"
  license "MIT"

  depends_on macos: :ventura

  on_macos do
    on_arm do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.2/sessionmap-0.1.0-beta.2-darwin-arm64.tar.gz"
      sha256 "f7e766263b2a2c4759ee8c238978583bd3156566567d48679bf641a6e02996c8"
    end

    on_intel do
      url "https://github.com/hao-cyber/session-map/releases/download/v0.1.0-beta.2/sessionmap-0.1.0-beta.2-darwin-x86_64.tar.gz"
      sha256 "4c0e4dce07c6cabd7a43ae913e096650f75819504473799a63f04c4381502a50"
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
