# Written by scripts/packages.sh in https://github.com/yezz123/mendwire for each
# release. Changes made here get lost.
class Mendwire < Formula
  desc "Finds vulnerable dependencies and proposes tested fixes"
  homepage "https://github.com/yezz123/mendwire"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.1.0/mendwire_0.1.0_darwin_arm64.tar.gz"
      sha256 "35a0cd1f135f601817656ebba5baebdf76457e8a67968c043fbaabe03eefdb78"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.1.0/mendwire_0.1.0_darwin_amd64.tar.gz"
      sha256 "443ee81b159e53713edebf1c959f6897050122e7fe33df6fb467baf39cb5497c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.1.0/mendwire_0.1.0_linux_arm64.tar.gz"
      sha256 "d3f1a6bda827df6928488776ad47317dbcebdd0ad33dbef5845c4ce5d499357f"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.1.0/mendwire_0.1.0_linux_amd64.tar.gz"
      sha256 "750612455774b0ac87d26976b18d1b23e35ceb40f6a86c3dd0020bf840e3d51b"
    end
  end

  def install
    bin.install "mendwire"
    generate_completions_from_executable(bin/"mendwire", "completion")
  end

  test do
    assert_match "mendwire #{version}", shell_output("#{bin}/mendwire version")
    (testpath/"mendwire.yml").write "version: 1\n"
    assert_match "is valid", shell_output("#{bin}/mendwire config validate")
  end
end
