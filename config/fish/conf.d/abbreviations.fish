# ========================
# ABBREVIATIONS (command short-words)
# ========================
# Edited by Settings → Terminal (SUPER+I), or by hand: one `abbr -a WORD EXPANSION` per line.
# Kept deliberately short. Abbreviations (not aliases) expand inline, so the
# real command stays visible and editable before it runs.
if status is-interactive
    abbr -a gs  git status
    abbr -a ga  git add
    abbr -a gc  git commit
    abbr -a gd  git diff
    abbr -a gp  git push
    abbr -a gl  git log --oneline --graph --decorate -20

    # the ~/.config dotfiles repository
    abbr -a cfg git -C ~/.config

    # documented safe Waybar restart: SIGUSR2 segfaults it while media plays
    abbr -a wbr 'killall waybar; hyprctl dispatch exec waybar'
end
