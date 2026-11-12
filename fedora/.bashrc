# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
    PATH="$HOME/scripts:$HOME/scripts:$PATH"
fi
export PATH

export EDITOR=vim
export VISUAL=vim

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# Remove deltas when installing or updating flatpaks
flatpak() {
    if [[ "$1" == "install" || "$1" == "update" ]]; then
        command flatpak "$1" --no-static-deltas "${@:2}"
    else
        command flatpak "$@"
    fi
}

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
