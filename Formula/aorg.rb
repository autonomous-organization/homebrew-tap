class Aorg < Formula
  desc "CLI for verifying, building, and running auto-org (.aorg) specifications"
  homepage "https://danielgerlag.github.io/auto-org/"
  version "0.1.0-preview.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.10/aorg-osx-arm64.tar.gz"
      sha256 "5b6370fe28e750f6bc026e75b25565c41cf43b02d287150b3e35d4ecb2cac318"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.10/aorg-osx-x64.tar.gz"
      sha256 "0b37ab2371c3834fb20f374d34e46929d45aedd18b79435c734e4bb29aeec1da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.10/aorg-linux-arm64.tar.gz"
      sha256 "c77a05c4c0a4f5d417b4ed91244d6adbee94a613d54a5eb6fd8717f6ee668334"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.10/aorg-linux-x64.tar.gz"
      sha256 "f0047b30337ed506f843a513d971c8fa0e814d36ba162f577462539217c5a3c9"
    end
  end

  def install
    bin.install "aorg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aorg --version")
  end
end
