# Written by scripts/packages.sh in https://github.com/yezz123/mendwire for each
# release. Changes made here get lost.
class Mendwire < Formula
  desc "Finds vulnerabilities, leaked secrets and unsafe workflows in projects"
  homepage "https://github.com/yezz123/mendwire"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.4.0/mendwire_0.4.0_darwin_arm64.tar.gz"
      sha256 "bcc9c6622628f66ae7fcde44e7edbafa173e1d23792bb73367032183d68b7291"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.4.0/mendwire_0.4.0_darwin_amd64.tar.gz"
      sha256 "b4f95ccf2a05d237fdd53e05358039a4a5cc4e7517be645090f151ef20b03193"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.4.0/mendwire_0.4.0_linux_arm64.tar.gz"
      sha256 "faaedfe0a676d4bca54cc2449ddeb9f53ef0826a45c7508dad2792b2f969a2ef"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.4.0/mendwire_0.4.0_linux_amd64.tar.gz"
      sha256 "b0fbf118e0f7bb68f9e2562a3f4a1c286dea1090121d98cc5d5adfed2a1a7b0c"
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
