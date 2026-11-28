class AgentPresence < Formula
  desc "Discord Rich Presence for Claude Code, Codex and T3 Code"
  homepage "https://github.com/jx-grxf/agent-presence"
  license "MIT"
  # No `version` stanza: Homebrew scans it from the URL, and `brew audit --strict`
  # rejects stating it twice.

  on_macos do
    on_arm do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.4.1/agent-presence-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "9c512932bb8c23b7319c126b7f218e457e0be1d6b73dfc454c79224d514489cd"
    end
    on_intel do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.4.1/agent-presence-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "817dd8dedf670606855ac5823a9d0be65856f31e6b00e1d9d8af6cf761c6c2be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jx-grxf/agent-presence/releases/download/v0.4.1/agent-presence-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "049d6bdfd64f29a6138bc711126fbc774c74bec4b17e92ad3908427a38c1f8c9"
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
