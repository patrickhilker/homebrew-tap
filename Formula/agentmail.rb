# Template for Formula/agentmail.rb in patrickhilker/homebrew-tap.
# The release workflow fills in 0.6.0 and aee3a63289b3ff40ebf565a33386ffc3a9ae272815a5ed51b6278dbf17f6c742 and pushes it to the tap.
class Agentmail < Formula
  desc "Email for AI agents on a catch-all IMAP/SMTP mailbox"
  homepage "https://github.com/patrickhilker/agentmail"
  url "https://github.com/patrickhilker/agentmail/releases/download/v0.6.0/agentmail.mjs"
  version "0.6.0"
  sha256 "aee3a63289b3ff40ebf565a33386ffc3a9ae272815a5ed51b6278dbf17f6c742"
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
