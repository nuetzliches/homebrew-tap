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
  version "0.59.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.59.0/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "8a721bb01d0d013180d824d8a40db1ba93ec231ca3be1e0dabcdc474a731fd9f"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.59.0/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "1054c1e528f77ff7a98bce4c5864958577acf2757d15e7ed7c4a28ddab1a567b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.59.0/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae3507a51a635231fa37f5608dccc8a0e836209219156e2e561629b40919e7ab"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.59.0/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63995eacd9a972f396a1a47e2cf71b04f1d460e29b93afbe3bf8d5eac10b5dd0"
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
