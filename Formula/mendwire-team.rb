# Written by scripts/packages.sh in https://github.com/yezz123/mendwire for each
# release. Changes made here get lost.
class MendwireTeam < Formula
  desc "Lets several AI agents work on one job of Mendwire"
  homepage "https://github.com/yezz123/mendwire"
  version "0.3.0"
  license "MIT"

  # Both only understand each other when they are from the same release. With this,
  # an upgrade of mendwire also upgrades mendwire-team.
  depends_on "yezz123/tap/mendwire"

  on_macos do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.3.0/mendwire-team_0.3.0_darwin_arm64.tar.gz"
      sha256 "3b93727e0263acdf497bbd832e41a9668b336f08e962a0024d3c18a2def9beba"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.3.0/mendwire-team_0.3.0_darwin_amd64.tar.gz"
      sha256 "e71173215ddc8b0cc8c20718aba790b31430c715d98497501a38f29b6a8bbfdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.3.0/mendwire-team_0.3.0_linux_arm64.tar.gz"
      sha256 "0c147997e3b210c0253fe67457bca02aa155f1177c754233507dfb838c18749d"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.3.0/mendwire-team_0.3.0_linux_amd64.tar.gz"
      sha256 "083390bc5d64df34f2c7e7d210952f35bd991388d735aa62c61b1d6e65524262"
    end
  end

  def install
    bin.install "mendwire-team"
  end

  test do
    assert_match "mendwire-team ", shell_output("#{bin}/mendwire-team --version")
  end
end
