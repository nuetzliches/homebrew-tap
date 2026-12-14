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
  version "0.60.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.60.0/devstack-aarch64-apple-darwin.tar.gz"
      sha256 "8901eb4ca2c0971be33510bfea9b84272b06293b118882671bfc535d42460524"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.60.0/devstack-x86_64-apple-darwin.tar.gz"
      sha256 "500b18b2078406a14b2438f497c5a1c23794a1fa712deb9b2d996cff8f4f6d3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.60.0/devstack-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e86bd53166f9ba505f79b3265a8ee53350166d67bcf3bc004045ff5451a21d5b"
    end
    on_intel do
      url "https://github.com/nuetzliches/devstack/releases/download/v0.60.0/devstack-x86_64-unknown-linux-musl.tar.gz"
      sha256 "01c375f7d2ae5c31981f13637f8822cdc7a61886e61a7f1983f0cef3bc188ad7"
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
