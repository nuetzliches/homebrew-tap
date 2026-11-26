# Rendered from packaging/homebrew/devstack.rb in nuetzliches/devstack: the
# release workflow fills in the version and the checksums and pushes it to
# nuetzliches/homebrew-tap (release.yml, job homebrew-tap). Edit it there,
# not in the tap.
#
# A formula, not a cask: Homebrew puts no quarantine flag on what a formula
# installs, so Gatekeeper lets the unsigned binary run (ADR-0054). No
# `service` block: devstack registers its hub at login itself, for every
# install, and `brew services` would start a second one on the same port.
class Devstack < Formula
  desc "Local development orchestrator for a whole stack, its worktrees and containers"
  homepage "https://github.com/nuetzliches/devstack"
  version "0.54.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.54.0/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "4bf04c02831afebabac54e54d76c197eb260508921acef41621008f0dddfd9ce"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.54.0/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "5c1e6adf9a66d3efb079b0e581dc090994f13512f1c08057710726b171c62f43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.54.0/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "09e43c98ee2b38a42001de4018746761e675247b9267cd08730bc2a05a1f7de5"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.54.0/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9403113e5fbe95cbfcc212652646ad4f9b41556975422be6f9e6387608497bfc"
    end
  end

  def install
    bin.install "devstack"
  end

  def caveats
    <<~EOS
      The dashboard hub starts at login once registered: by the first
      `devstack up`, or now with `devstack hub install`
      (DEVSTACK_NO_HUB_INTEGRATION=1 before either: never).
      `devstack update` and the dashboard's update run `brew upgrade devstack`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devstack --version")
  end
end
