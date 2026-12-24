# Written by scripts/packages.sh in https://github.com/yezz123/mendwire for each
# release. Changes made here get lost.
class Mendwire < Formula
  desc "Finds vulnerable dependencies and proposes tested fixes"
  homepage "https://github.com/yezz123/mendwire"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.2.0/mendwire_0.2.0_darwin_arm64.tar.gz"
      sha256 "9accf236fe45b1271267179449d32968022588c9771d0c3777f005675246bfd6"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.2.0/mendwire_0.2.0_darwin_amd64.tar.gz"
      sha256 "5fe0126b3d08aa46fa8a0dbafb880ad1cc79d6d31b2032c30a566945e934b01a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.2.0/mendwire_0.2.0_linux_arm64.tar.gz"
      sha256 "909459e38f5a16bd7dc6bf6b2eecb962cf0ae2820157e1d2b66f3814f4a79587"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.2.0/mendwire_0.2.0_linux_amd64.tar.gz"
      sha256 "3a57790b257c80d88fcc4d26d32436623bcdbb70165774851339c0ff652a270f"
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
