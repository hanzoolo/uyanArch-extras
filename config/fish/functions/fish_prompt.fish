# Two-line prompt. Text and colours come from conf.d/terminal-design.fish (Settings → Terminal);
# each fallback below is the original design, so the prompt still works without that file.
function fish_prompt
    set -l last_status $status

    set -q td_c_frame; or set -l td_c_frame brblack
    set -q td_c_icon; or set -l td_c_icon cyan
    set -q td_c_label; or set -l td_c_label black
    set -q td_c_user; or set -l td_c_user white
    set -q td_c_path; or set -l td_c_path blue
    set -q td_c_symbol; or set -l td_c_symbol green
    set -q td_prompt_icon; or set -l td_prompt_icon 󰣇
    set -q td_prompt_label; or set -l td_prompt_label ARCH
    set -q td_prompt_symbol; or set -l td_prompt_symbol ❯
    set -q td_prompt_git; or set -l td_prompt_git yes

    # Top line
    set_color $td_c_frame
    printf "╭─ "

    if test -n "$td_prompt_icon"
        set_color $td_c_icon
        printf "%s " $td_prompt_icon
    end

    set_color $td_c_label
    printf "%s" $td_prompt_label

    # status indicator (always visible)
    if test $last_status -ne 0
        set_color red
    else
        set_color yellow
    end
    printf "×"

    set_color $td_c_user
    printf "%s" (whoami)

    # working directory
    set_color $td_c_frame
    printf " in "
    set_color -o $td_c_path
    printf "%s" (prompt_pwd)

    # git branch + dirty state, only inside a repository
    if test "$td_prompt_git" != no
        set -l __git (fish_git_prompt)
        if test -n "$__git"
            set_color $td_c_frame
            printf " on"
            set_color magenta
            printf "%s" $__git
        end
    end

    printf "\n"

    # Claude Code paused (Ctrl+Z → "Pause it" on the Hyprland card): say how to get back
    if jobs -c 2>/dev/null | string match -q 'claude*'
        set_color yellow
        printf "⏸  claude is paused here — type fg to return to it\n"
    end

    # Bottom line
    set_color $td_c_frame
    printf "╰──── "

    set_color $td_c_symbol
    printf "%s " $td_prompt_symbol

    set_color normal
end
