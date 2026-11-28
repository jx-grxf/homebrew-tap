class Dirhop < Formula
  desc "Fast fuzzy folder picker for your terminal"
  homepage "https://github.com/jx-grxf/dirhop"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jx-grxf/dirhop/releases/download/v0.4.0/dirhop-aarch64-apple-darwin.tar.gz"
      sha256 "e7b0d66e523178a7a0f1ef8f6abae8a932c73bad322cd2e1de3b4df9f551b057"
    end
    on_intel do
      url "https://github.com/jx-grxf/dirhop/releases/download/v0.4.0/dirhop-x86_64-apple-darwin.tar.gz"
      sha256 "bfee9d555e50ead358da4eba6d42b860351278669719b5040ab030d37b892c11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jx-grxf/dirhop/releases/download/v0.4.0/dirhop-aarch64-unknown-linux-musl.tar.gz"
      sha256 "07258cb0de26f75fb034ec733e94e616291d136790db9666d1f7e496ff703e77"
    end
    on_intel do
      url "https://github.com/jx-grxf/dirhop/releases/download/v0.4.0/dirhop-x86_64-unknown-linux-musl.tar.gz"
      sha256 "461e514cfb999fd7a6df4ab54cdf7c3d216e3a649084847bb9e0560cf25e3514"
    end
  end

  def install
    bin.install "dirhop"
  end

  def caveats
    <<~EOS
      Run `dirhop setup` once to pick a command name and a shortcut.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dirhop --version")
  end
end
