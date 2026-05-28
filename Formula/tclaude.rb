class Tclaude < Formula
  desc "Tmux session manager for Claude Code"
  homepage "https://github.com/BoutLabs/tclaude"
  url "https://github.com/BoutLabs/tclaude/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "abc167580e982dc53f77a2cd6c5a6eaa660706dffb917d0c464a649cbaba138d"
  license "MIT"

  depends_on "tmux"

  def install
    bin.install "bin/tclaude"
    bin.install "bin/tclaude-list"
    bin.install "bin/tclaude-setup"
    bin.install "bin/tclaude-kill"
    bin.install "bin/tclaude-all"
    bin.install "bin/tclaude-log"

    zsh_completion.install "completions/_tclaude"
    zsh_completion.install "completions/_tclaude-kill"
    zsh_completion.install "completions/_tclaude-log"

    (share/"tclaude/hooks").install "hooks/notify-telegram.sh"
  end

  def caveats
    <<~EOS
      To set up Telegram notifications, run:
        tclaude-setup

      To install the notification hook, symlink it:
        mkdir -p ~/.claude/hooks
        ln -sf #{opt_share}/tclaude/hooks/notify-telegram.sh ~/.claude/hooks/notify-telegram.sh
    EOS
  end

  test do
    assert_match "No tmux sessions running", shell_output("#{bin}/tclaude-list 2>&1", 0)
  end
end
