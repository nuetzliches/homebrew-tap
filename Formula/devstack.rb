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
  version "0.61.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.61.0/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "51802b5dafbbb0444437399235b541d3a8f78f519411689390a971be840b385a"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.61.0/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "549a6686f86c3e965128095888802a86c4475cd1e8911e6de8bd98218a0c0f0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.61.0/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c622e0137188c64fbb0d00a7c467c33c712bdd5e6cac92bbf52f4ac77a0e0715"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.61.0/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "124e43cbad59a05d9674c72ca4b2011976c9e406428b9c26b6f5045dc37e04de"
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
