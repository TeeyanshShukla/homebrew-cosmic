class Cosmic < Formula
  desc "Cosmic AI local agent CLI"
  homepage "https://github.com/TeeyanshShukla/Cosmic"
  version "1.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TeeyanshShukla/Cosmic/releases/download/v#{version}/cosmic-darwin-arm64.tar.gz"
      sha256 "5bf741638a5334ddf1739979ab26789cf60a9d359cb3b86d39e304f7f7632586"
    else
      url "https://github.com/TeeyanshShukla/Cosmic/releases/download/v#{version}/cosmic-darwin-x64.tar.gz"
      sha256 "f81b2d182d0b73308269187409284eac277de1eaff358e4d067960c3539e3b9b"
    end
  end

  def install
    bin.install Dir["cosmic*"][0] => "cosmic"
  end

  test do
    assert_match "Cosmic CLI", shell_output("#{bin}/cosmic help")
  end
end
