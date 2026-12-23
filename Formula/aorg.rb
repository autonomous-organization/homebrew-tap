class Aorg < Formula
  desc "CLI for verifying, building, and running auto-org (.aorg) specifications"
  homepage "https://danielgerlag.github.io/auto-org/"
  version "0.1.0-preview.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.12/aorg-osx-arm64.tar.gz"
      sha256 "3d69a355af4dc4e14394db4cbb28df05e192e7dee24e0686b929c01e4aaf8734"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.12/aorg-osx-x64.tar.gz"
      sha256 "275505bfd3fbc01ba405cbc5e3b23c2b8c4ed7705df277818cf10185d387bdb9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.12/aorg-linux-arm64.tar.gz"
      sha256 "82c23079ae13dbe6d963b0f4464fea4eb939ec25d143e3f258549dd17d2bcfbb"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.12/aorg-linux-x64.tar.gz"
      sha256 "8d769f809dee2948d48e0e31755bbb88a92e6b02fe56a6061aaf32ed78c3e555"
    end
  end

  def install
    bin.install "aorg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aorg --version")
  end
end
