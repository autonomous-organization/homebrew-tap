class AorgServer < Formula
  desc "No-code appliance and control-plane host for auto-org"
  homepage "https://danielgerlag.github.io/auto-org/"
  version "0.1.0-preview.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.10/aorg-server-osx-arm64.tar.gz"
      sha256 "3205ca6559e243b735538139fbd73de50dffa2997bdb409c5368fe2ed273d04c"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.10/aorg-server-osx-x64.tar.gz"
      sha256 "5cdcfc7b5a62275504f7465fbdfb8cc4b4b5c4ec988e5517e9534bd3b89d35ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.10/aorg-server-linux-arm64.tar.gz"
      sha256 "c04d08e9b35438ae4e88e153f8e66bca1df290fd74c173b51f0ca2ebae50b029"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.10/aorg-server-linux-x64.tar.gz"
      sha256 "37075aaca2484bf01ba39deb6ca1ac6a485b13511a8546147b3dc58912a055d9"
    end
  end

  def install
    bin.install "aorg-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aorg-server --version")
  end
end
