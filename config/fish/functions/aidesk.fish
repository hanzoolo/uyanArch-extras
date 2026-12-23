function aidesk --description 'Open the AI discussion desk: a separate Claude session (~/development/ai-desk)'
    # A Claude Code session of its own, apart from the one used for coding:
    # sessions and memory are per folder, so the two never mix.
    # Rules for the desk: ~/development/ai-desk/CLAUDE.md
    if not systemctl --user -q is-active ai-bridge
        echo "aidesk: the AI bridge isn't running, so ChatGPT/Gemini/Grok won't answer." >&2
        echo "        start it with:  systemctl --user start ai-bridge" >&2
    end
    # Through Hyprland, so the window isn't a child of this shell.
    # Runs `claude` inside fish, so if it's paused (Ctrl+Z, after the Hyprland
    # confirm) you land at a prompt where `fg` brings it back.
    hyprctl dispatch exec "foot --title 'AI desk' --app-id ai-desk --working-directory $HOME/development/ai-desk fish -C claude" >/dev/null
end
