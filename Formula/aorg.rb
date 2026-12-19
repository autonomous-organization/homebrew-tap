class Aorg < Formula
  desc "CLI for verifying, building, and running auto-org (.aorg) specifications"
  homepage "https://danielgerlag.github.io/auto-org/"
  version "0.1.0-preview.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.9/aorg-osx-arm64.tar.gz"
      sha256 "d25adc8e134278abd2bf3a4140c309994db84fbed37491c40cdf0dde7e19519e"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.9/aorg-osx-x64.tar.gz"
      sha256 "dab00f6ef22a0100d6aa894b90a6345744d833ced06491af9236d17e65f483bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.9/aorg-linux-arm64.tar.gz"
      sha256 "d6c05232c23cd61d4b5026ca304bec0fc2b60a67cd70f8086e0aa25e85c72017"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.9/aorg-linux-x64.tar.gz"
      sha256 "02b8dd21fb09a909a4681cf80dde46c8fee9139f6d4d875b720a64134665db72"
    end
  end

  def install
    bin.install "aorg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aorg --version")
  end
end
