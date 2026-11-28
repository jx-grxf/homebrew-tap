class AgentPresence < Formula
  desc "Discord Rich Presence for Claude Code and Codex"
  homepage "https://github.com/jx-grxf/agent-presence"
  license "MIT"
  # No `version` stanza: Homebrew scans it from the URL, and `brew audit --strict`
  # rejects stating it twice.

  on_macos do
    on_arm do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.4.0/agent-presence-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "6718999a16b3ca0dc6ed09aae93a9f5cac84d4f019ef8d314790b0fc104e92ca"
    end
    on_intel do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.4.0/agent-presence-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "27e224c2565ca86fd83b4ab1065af73a5872bdd7ac97eca978dd134567d65ea3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.4.0/agent-presence-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "845c0da99ce97c81d0cca0b5a30ec2c400b38905dbbe9d67974df456c3c49c97"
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
