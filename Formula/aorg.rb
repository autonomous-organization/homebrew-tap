class Aorg < Formula
  desc "CLI for verifying, building, and running auto-org (.aorg) specifications"
  homepage "https://danielgerlag.github.io/auto-org/"
  version "0.1.0-preview.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.11/aorg-osx-arm64.tar.gz"
      sha256 "ecd40b21c5c232793a0f15595821a33108882c8e52ede6e1477112abd873bbb2"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.11/aorg-osx-x64.tar.gz"
      sha256 "d86080e13c517f540a3f67065074ef9c190c4fe96af7b1893ba9818e629bd600"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.11/aorg-linux-arm64.tar.gz"
      sha256 "c1dc493aca7aed513bb257f85ca19fda6989abec04976a4824656416415bd200"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.11/aorg-linux-x64.tar.gz"
      sha256 "53e1a6f4f67162e34d4f6a2b2933479170351d1008808e44647d263ce5ed24ef"
    end
  end

  def install
    bin.install "aorg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aorg --version")
  end
end
