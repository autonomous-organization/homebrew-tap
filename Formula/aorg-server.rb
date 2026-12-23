class AorgServer < Formula
  desc "No-code appliance and control-plane host for auto-org"
  homepage "https://danielgerlag.github.io/auto-org/"
  version "0.1.0-preview.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.12/aorg-server-osx-arm64.tar.gz"
      sha256 "80ad9661b2c8717ee31543e584fb8cb891baf48950512609b40d9bb476ddbff7"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.12/aorg-server-osx-x64.tar.gz"
      sha256 "c60422f2d9105713a68740afaa2fae93a7a5462b2381d9d44e5ab09b4e6cb261"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.12/aorg-server-linux-arm64.tar.gz"
      sha256 "1b79986022c7456c43df90ac17de38710d2c1cf25328ffd6bbc3e5c0bae12bcc"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.12/aorg-server-linux-x64.tar.gz"
      sha256 "b17c98b7e548131ff0e954ff3a806c35e287edc17907f72eaac81dc7cfba645d"
    end
  end

  def install
    bin.install "aorg-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aorg-server --version")
  end
end
