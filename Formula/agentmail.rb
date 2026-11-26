# Template for Formula/agentmail.rb in patrickhilker/homebrew-tap.
# The release workflow fills in 0.5.0 and 262b4ddda23bf541da5f978c37fbc54f5f1defbc804b363ae56c3a3c61877f25 and pushes it to the tap.
class Agentmail < Formula
  desc "Email for AI agents on a catch-all IMAP/SMTP mailbox"
  homepage "https://github.com/patrickhilker/agentmail"
  url "https://github.com/patrickhilker/agentmail/releases/download/v0.5.0/agentmail.mjs"
  version "0.5.0"
  sha256 "262b4ddda23bf541da5f978c37fbc54f5f1defbc804b363ae56c3a3c61877f25"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "agentmail.mjs"
    (bin/"agentmail").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/agentmail.mjs" "$@"
    SH
  end

  def caveats
    <<~EOS
      Set up the mailbox and the Claude Code skill:
        agentmail config init
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agentmail --version").strip
  end
end
