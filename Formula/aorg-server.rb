class AorgServer < Formula
  desc "No-code appliance and control-plane host for auto-org"
  homepage "https://danielgerlag.github.io/auto-org/"
  version "0.1.0-preview.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.9/aorg-server-osx-arm64.tar.gz"
      sha256 "6bdce86ea80e349844b81f99ea74d358b26c4fa33f58631fd5d615d1f3426d31"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.9/aorg-server-osx-x64.tar.gz"
      sha256 "13f4c4f265ee01512415a6602c62bc510fe996e1194f8a2ad8131c2a7a50e49f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.9/aorg-server-linux-arm64.tar.gz"
      sha256 "ff7636cf4b3ce110a97813e55851398e54ddd00720204ff969d541a14b03bdde"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.9/aorg-server-linux-x64.tar.gz"
      sha256 "c15f1a3ffe98dfac59c10a6f11358bfbeeb1a7659ea7fd70830c3269bf17b67c"
    end
  end

  def install
    bin.install "aorg-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aorg-server --version")
  end
end
