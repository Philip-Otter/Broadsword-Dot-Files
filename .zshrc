
# The following lines were added by compinstall

zstyle ':completion:*' completer _complete _ignored _approximate
zstyle ':completion:*' format '%d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|[._-]=* r:|=*'
zstyle ':completion:*' menu select=5
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle :compinstall filename '/home/rice/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall
# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
setopt notify
unsetopt beep
bindkey -v
# End of lines configured by zsh-newuser-install

# Left prompt
PROMPT='%F{#a8a9ad}0%f%F{#673b30}---%f%F{#a8a9ad}{%f%F{#c2beb5}====%f%F{#9e2a22}%~%f%F{#c2beb5}====>%f '

# Right prompt
RPROMPT='%F{#3b3936}[%D{%Y-%m-%d}]%f %F{#673b30}-%f %F{#3b3936}[%D{%H:%M}]%f %F{#673b30}-%f %F{#3b3936}[%n@%M]%f'

# Path Inclusions
## Dotnet Tools
export PATH="$PATH:$HOME/.dotnet/tools"
