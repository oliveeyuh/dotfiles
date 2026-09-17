# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -e
# End of lines configured by zsh-newuser-install

# The following lines were added by compinstall
zstyle :compinstall filename '/home/liv/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

export PATH=$PATH:/home/liv/.spicetify
alias updatespicetify="sudo chmod a+wr /var/lib/flatpak/app/com.spotify.Client/x86_64/stable/active/files/extra/share/spotify && sudo chmod a+wr -R /var/lib/flatpak/app/com.spotify.Client/x86_64/stable/active/files/extra/share/spotify/Apps && spicetify update"

alias updatevencord="sudo /home/liv/Desktop/stuff/applications/VencordInstallerCli-linux"

#git branch code
git_prompt() {
    local branch="$(git symbolic-ref HEAD 2> /dev/null | cut -d'/' -f3-)"
    local branch_truncated="${branch:0:30}"

    if (( ${#branch} > ${#branch_truncated} )); then
        branch="${branch_truncated}..."
    fi

    [ -n "${branch}" ] && echo " (${branch})"
}

#new prompt

setopt PROMPT_SUBST
PROMPT='%F{cyan}%n%f@%F{cyan}%M%f %F{magenta}%~$(git_prompt)%f > '

#old prompt

#setopt PROMPT_SUBST
#PROMPT='%B%F{cyan}%n%b%f@%B%F{cyan}%M%B%f %~ > '


alias ls='ls --color=auto'
alias grep='grep --color=auto'

alias clear="printf '\e[H\e[3J'"

alias update="yay && flatpak update"

alias fetch="hyfetch"

alias nighton="systemctl --user start gammastep"
alias nightoff="systemctl --user stop gammastep"

alias resetxdg="systemctl --user restart xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-hyprland"
