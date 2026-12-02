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
  version "0.57.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.57.0/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "664ff0649578f5d8193f44feca1d87bd5cb3828850aa89952a6f8fa8e379353a"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.57.0/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "239f199cee8e234390537fde1a22cc2ce03f1d6c60635c2ce82e48c1a8ad8606"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.57.0/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d41c6cf6e195bb24751f319ec4cb69c7c06c57d2a23d75aa47a827e1df650fe3"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.57.0/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a25e72f5b9f3df1fc0b91ee1b239c64aa3dbce1f18187989148ed14b65f49cb7"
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
