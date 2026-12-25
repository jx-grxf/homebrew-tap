class AgentPresence < Formula
  desc "Discord Rich Presence for Claude Code, Codex and T3 Code"
  homepage "https://github.com/jx-grxf/agent-presence"
  license "MIT"
  # No `version` stanza: Homebrew scans it from the URL, and `brew audit --strict`
  # rejects stating it twice.

  on_macos do
    on_arm do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.5.0/agent-presence-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "32d5efaa27667412618158513e6fd226e2358bc0740367198db59063371d5590"
    end
    on_intel do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.5.0/agent-presence-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "913c4ebc0a726a3718e10e56f0ef83e3124054b35507f219dd4bddfd5b4fe91c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.5.0/agent-presence-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db4c869b5a26521c2de6d925a33d6f0e7938fd4944ed5e7a0f561062d643ab92"
    end
  end

  def install
    bin.install "agent-presence"
  end

  # Deliberately not a post_install hook: Homebrew sandboxes it and a formula must not
  # write outside the prefix, so wiring ~/.claude and ~/.codex is the user's call.
  def caveats
    <<~EOS
      One command left — it detects Claude Code and Codex and wires them up:

        agent-presence

      Then `agent-presence config` to choose what the card shows.
      Nothing identifying is shown by default.
    EOS
  end

  test do
    assert_match "agent-presence", shell_output("#{bin}/agent-presence --version")
  end
end
