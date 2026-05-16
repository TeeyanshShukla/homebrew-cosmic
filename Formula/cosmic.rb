class Cosmic < Formula
  desc "Cosmic AI local agent CLI"
  homepage "https://github.com/TeeyanshShukla/Cosmic"
  version "1.0.2"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TeeyanshShukla/Cosmic/releases/download/v#{version}/cosmic-darwin-arm64.tar.gz"
      sha256 "8c6ac3b3987b2716dd477a50f29395be8596b31884ed4dd7e24b62e7f5b4285b"
    else
      url "https://github.com/TeeyanshShukla/Cosmic/releases/download/v#{version}/cosmic-darwin-x64.tar.gz"
      sha256 "bd1bd3f4668b1fd78cc5958ecd243f42db942759f36b99f8b185c1014facdf22"
    end
  end

  def install
    bin.install Dir["cosmic*"][0] => "cosmic"
  end

  test do
    assert_match "Cosmic CLI", shell_output("#{bin}/cosmic help")
  end
end
