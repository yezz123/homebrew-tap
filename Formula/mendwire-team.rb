# Written by scripts/packages.sh in https://github.com/yezz123/mendwire for each
# release. Changes made here get lost.
class MendwireTeam < Formula
  desc "Lets several AI agents work on one job of Mendwire"
  homepage "https://github.com/yezz123/mendwire"
  version "0.5.0"
  license "MIT"

  # For those who installed it before mendwire brought it along.
  deprecate! date: "2026-12-27", because: "comes with mendwire now", replacement_formula: "yezz123/tap/mendwire"

  # With this, an upgrade of mendwire also upgrades mendwire-team.
  depends_on "yezz123/tap/mendwire"

  on_macos do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire-team_0.5.0_darwin_arm64.tar.xz"
      sha256 "aa145bc6174de1bb864baa6d7a446bcace13a3f720a1e89b68ffd320bf82fadd"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire-team_0.5.0_darwin_amd64.tar.xz"
      sha256 "db37fb8eaec363f2ab920288fc17b0cd23c7154ee2be6580484603588353d7ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire-team_0.5.0_linux_arm64.tar.xz"
      sha256 "7036356cc64c7da581b2fbcd215fb91d9623e0565a2222096a81cef554fc4f8f"
    end
    on_intel do
      url "https://github.com/yezz123/mendwire/releases/download/v0.5.0/mendwire-team_0.5.0_linux_amd64.tar.xz"
      sha256 "8743ff1e5f2834c7bbd9a2e2480ff2c0758a246c7ec61524a7ad758196fe7c0f"
    end
  end

  def install
    bin.install "mendwire-team"
  end

  test do
    assert_match "mendwire-team ", shell_output("#{bin}/mendwire-team --version")
  end
end
