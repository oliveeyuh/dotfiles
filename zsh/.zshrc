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

setopt PROMPT_SUBST
PROMPT='%B%F{cyan}%n%f%b@%B%F{cyan}%M%f%b %~ > '

alias ls='ls --color=auto'
alias grep='grep --color=auto'

alias clear="printf '\e[H\e[3J'"

alias update="yay && flatpak update"

alias fetch="hyfetch"

alias nighton="systemctl --user start hyprsunset"
alias nightoff="systemctl --user stop hyprsunset"
