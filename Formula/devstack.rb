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
  version "0.55.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.55.1/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "14e44d7f1bc229f84a247b158ba4402f6ebf77bb8c95ecd334429ac73b6fe8aa"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.55.1/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "2a16b376b4799c088c1ec2fc31ce1b2b96a31d6b7b38cfb05490a404d0a4dc3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.55.1/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "86de18638cb4f0c1960ce05b014e9913fa3c7643a439b456257fca03b1e85fff"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.55.1/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "228b0db7179db21d53a76c950668d74b35c675f9b346acefe4f3f147e8e493f0"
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
