# Written by scripts/packages.sh in https://github.com/yezz123/mendwire for each
# release. Changes made here get lost.
class MendwireTeam < Formula
  desc "Lets several AI agents work on one job of Mendwire"
  homepage "https://github.com/yezz123/mendwire"
  version "0.4.0"
  license "MIT"

  # Both only understand each other when they are from the same release. With this,
  # an upgrade of mendwire also upgrades mendwire-team.
  depends_on "yezz123/tap/mendwire"

  on_macos do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.4.0/mendwire-team_0.4.0_darwin_arm64.tar.gz"
      sha256 "2de6aaa53478fc8a5c0d0a5aa0cf74b9290cc5adafb34af9f0cdfaea4c8faec4"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.4.0/mendwire-team_0.4.0_darwin_amd64.tar.gz"
      sha256 "e0f5bd6622a5fe6d73ef38109746dfbb394eae1f6bd547cc29fe09cb5c7411d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.4.0/mendwire-team_0.4.0_linux_arm64.tar.gz"
      sha256 "9eeefacecef75729c52385cf8afa07442a161e172b0cde856e0118c8e856054f"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.4.0/mendwire-team_0.4.0_linux_amd64.tar.gz"
      sha256 "44130c56d4e99fdcadf0d3ec5651bf1418a3b4a2910d2081734b7b9e34c474ff"
    end
  end

  def install
    bin.install "mendwire-team"
  end

  test do
    assert_match "mendwire-team ", shell_output("#{bin}/mendwire-team --version")
  end
end
