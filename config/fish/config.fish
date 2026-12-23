
set -g fish_greeting ""

# Logo + info box (fastfetch) when a terminal opens. Design values, the prompt and the
# abbreviations live in conf.d/terminal-design.fish, functions/fish_prompt.fish and
# conf.d/abbreviations.fish (all edited by Settings → Terminal, SUPER+I).
# TERMINAL_PLAIN=1 (SUPER+SHIFT+Enter) skips the box once; it is cleared so terminals
# started from this shell show it again.
if status is-interactive; and test "$td_show_box" != no; and not set -q TERMINAL_PLAIN
    fastfetch
end
set -e TERMINAL_PLAIN

# Hermes Agent — ensure ~/.local/bin is on PATH
fish_add_path "$HOME/.local/bin"

fish_add_path ~/development/flutter/bin


# ========================
# GIT PROMPT
# ========================
# Used by functions/fish_prompt.fish. Show branch plus dirty/staged/untracked markers.
set -g __fish_git_prompt_show_informative_status 1
set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_showuntrackedfiles 1
set -g __fish_git_prompt_char_stateseparator ' '

# ========================
# TOOL INTEGRATION
# ========================
# All three are already installed; they were never wired into the shell.
if status is-interactive
    # zoxide: `z <partial>` jumps to a frecent directory, `zi` picks interactively
    zoxide init fish | source

    # fzf: Ctrl-R fuzzy history, Ctrl-T file picker, Alt-C directory jump
    fzf --fish | source
end

