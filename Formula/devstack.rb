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
  version "0.55.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.55.0/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "8531aeb1206b6125cc2a4cb34b4bdc3c749c305f3a3bf8dd6f07546fde2934e0"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.55.0/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "4bdc80e4f96fb8cfff78bd1608bf4106db933f7e83bfba2124f58f76974254ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.55.0/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a4611bdb3e78658e8ced62ff15698d7ed42505f7c89ad4c032b8140100a4f6fc"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.55.0/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de5d0fc8620970d18ce4777dba738f496f38ccef70fca2da5955c6b6d1c6bead"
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
