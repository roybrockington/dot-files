#if status is-interactive
# Commands to run in interactive sessions can go here
#end

# general
set fish_greeting ""
set -gx TERM xterm-256color
bind \ct '~/.local/bin/tmux-sessionizer'

# theme
set -g theme_color_scheme terminal-dark
set -g fish_prompt_pwd_dir_length 1
set -g theme_display_user yes
set -g theme_hide_hostname no
set -g theme_hostname always
set -g theme_powerline_fonts yes
set -g theme_nerd_fonts no
set -g fish_prompt_pwd_dir_length 0

# networking
alias dhcp="sudo ipconfig set en0 BOOTP && sudo ipconfig set en0 DHCP"
alias vim="nvim"
export PATH="$HOME/.local/bin:$PATH"
