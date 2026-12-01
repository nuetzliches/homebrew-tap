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
  version "0.56.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.56.0/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "480a29f4400155d5c79ee4b693be62b9bea61977549fd6cd1776b13b120e914c"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.56.0/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "401348125c7d55ff87a776242454a2e23a36ee69557c0140d0caa656806003b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.56.0/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "05f25ddff78cec29460b6dea81a9ef31265f6fba3c0e8a47fb0de123c0797bc3"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.56.0/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "66058bb805ab5720201d3f0d90ba62275dd445fa0ffd85110aabd31122e2e472"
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
