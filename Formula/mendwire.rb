# Written by scripts/packages.sh in https://github.com/yezz123/mendwire for each
# release. Changes made here get lost.
class Mendwire < Formula
  desc "Finds vulnerabilities, leaked secrets and unsafe workflows in projects"
  homepage "https://github.com/yezz123/mendwire"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire_0.5.0_darwin_arm64.tar.gz"
      sha256 "6c4c742b6a6ed39ecce423c76ff6541bcb41957cfce79211e18892e2ba666204"

      resource "mendwire-team" do
        url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire-team_0.5.0_darwin_arm64.tar.xz"
        sha256 "aa145bc6174de1bb864baa6d7a446bcace13a3f720a1e89b68ffd320bf82fadd"
      end
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire_0.5.0_darwin_amd64.tar.gz"
      sha256 "6541095cd174a8747ec04c84d0a1781273221f496be224d2186f8234540729d6"

      resource "mendwire-team" do
        url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire-team_0.5.0_darwin_amd64.tar.xz"
        sha256 "db37fb8eaec363f2ab920288fc17b0cd23c7154ee2be6580484603588353d7ca"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire_0.5.0_linux_arm64.tar.gz"
      sha256 "2a8a87f806a9c5f012adc87bcc34062c541b7227f97c26d866199beddd77150c"

      resource "mendwire-team" do
        url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire-team_0.5.0_linux_arm64.tar.xz"
        sha256 "7036356cc64c7da581b2fbcd215fb91d9623e0565a2222096a81cef554fc4f8f"
      end
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire_0.5.0_linux_amd64.tar.gz"
      sha256 "e80871ae3b69881e78567d4f5599687ecaa77ed10300e463a81bd6c1dfe16db5"

      resource "mendwire-team" do
        url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire-team_0.5.0_linux_amd64.tar.xz"
        sha256 "8743ff1e5f2834c7bbd9a2e2480ff2c0758a246c7ec61524a7ad758196fe7c0f"
      end
    end
  end

  def install
    bin.install "mendwire"
    # The program with the agents. Mendwire looks for it there, and nobody starts it
    # by hand. In bin, it would be in the way of the formula mendwire-team.
    resource("mendwire-team").stage { libexec.install "mendwire-team", "NOTICE.txt" }
    generate_completions_from_executable(bin/"mendwire", "completion")
  end

  test do
    assert_match "mendwire #{version}", shell_output("#{bin}/mendwire --version")
    (testpath/"mendwire.yml").write "version: 1\n"
    assert_match "is valid", shell_output("#{bin}/mendwire config validate")
    assert_match "mendwire-team #{version} ", shell_output("#{libexec}/mendwire-team --version")
  end
end
