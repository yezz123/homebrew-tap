# Written by scripts/packages.sh in https://github.com/yezz123/mendwire for each
# release. Changes made here get lost.
class Mendwire < Formula
  desc "Finds vulnerabilities, leaked secrets and unsafe workflows in projects"
  homepage "https://github.com/yezz123/mendwire"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.3.0/mendwire_0.3.0_darwin_arm64.tar.gz"
      sha256 "4c02966e4511a3e3a1b799a8b9f2c15c1546014c15d1310f2fbc47ae5f5648a5"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.3.0/mendwire_0.3.0_darwin_amd64.tar.gz"
      sha256 "28871177c9e29d6cd3d3fa95f1a4d98d047725181cac8c7aaebeec10c138afc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.3.0/mendwire_0.3.0_linux_arm64.tar.gz"
      sha256 "a7d52f9d1ddaf4405c6045ce1f92f324d2066a807aa67c0c612c7f42bc009642"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.3.0/mendwire_0.3.0_linux_amd64.tar.gz"
      sha256 "d1350bbbc80770703bc355e3a20481a88f31329bdff03369ca7a3f33a4bb3309"
    end
  end

  def install
    bin.install "mendwire"
    generate_completions_from_executable(bin/"mendwire", "completion")
  end

  test do
    assert_match "mendwire #{version}", shell_output("#{bin}/mendwire --version")
    (testpath/"mendwire.yml").write "version: 1\n"
    assert_match "is valid", shell_output("#{bin}/mendwire config validate")
  end
end
