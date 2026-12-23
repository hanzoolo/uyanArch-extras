# Terminal startup design: the values Settings → Terminal (SUPER+I) edits.
# One `set -g` per line; the panel rewrites only the value. Read by config.fish (the
# logo + info box) and functions/fish_prompt.fish (the two-line prompt).
# Colours are ANSI names (black red green yellow blue magenta cyan white, their br… versions,
# normal), so they follow the active look's terminal palette.

# show the fastfetch logo + info box when an interactive terminal opens (yes / no)
set -g td_show_box 'yes'

# prompt: ╭─ <icon> <label>×<user> in <dir> on <git>
#         ╰──── <symbol>
set -g td_prompt_icon '󰣇'
set -g td_prompt_label 'ARCH'
set -g td_prompt_symbol '❯'
set -g td_prompt_git 'yes'

set -g td_c_frame 'brblack'
set -g td_c_icon 'cyan'
set -g td_c_label 'black'
set -g td_c_user 'white'
set -g td_c_path 'blue'
set -g td_c_symbol 'green'
