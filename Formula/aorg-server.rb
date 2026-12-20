class AorgServer < Formula
  desc "No-code appliance and control-plane host for auto-org"
  homepage "https://danielgerlag.github.io/auto-org/"
  version "0.1.0-preview.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.11/aorg-server-osx-arm64.tar.gz"
      sha256 "4ec67233ec9fecdd128b3dd3ace242318949049a86068b452099086cd5b9d969"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.11/aorg-server-osx-x64.tar.gz"
      sha256 "ba91ea96915cc8eb4a636af2b9c56c231f8e39ef12f98c2e01343086e679013d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.11/aorg-server-linux-arm64.tar.gz"
      sha256 "ba1054496ecc8776d6c5d9dacfef54b26c8200a94fb4a9b1f67528ddd93235f2"
    end
    on_intel do
      url "https://github.com/danielgerlag/auto-org/releases/download/v0.1.0-preview.11/aorg-server-linux-x64.tar.gz"
      sha256 "9210ab0f2e35fabecac4b65b7fab1c0e22ee24941630644f147e74725df6ffec"
    end
  end

  def install
    bin.install "aorg-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aorg-server --version")
  end
end
