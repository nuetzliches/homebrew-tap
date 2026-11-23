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
  version "0.53.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.53.0/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "eef1841a8a7ff8bd96d52ad5f4f7f910216500b1d70c157ff0cdaaa7cac6de86"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.53.0/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "ec7847e8074d692ead13cc6492a579c463ff4b7b51b317d096a77918098a9942"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.53.0/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "94c28963b60a76782c3670b9dc5f292f99866250be3bdd7e749904ebec87fb82"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.53.0/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "346479a7f0be3910413094879eea3213fa4879cd68b651558b37f7687c94f22b"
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
