#!/bin/zsh

if [[ -z $HOMEBREW_PREFIX ]]; then
  for HOMEBREW_PREFIX in /opt/homebrew /usr/local; do
    [[ -x $HOMEBREW_PREFIX/bin/brew ]] && break
  done
fi
export HOMEBREW_PREFIX

_zshell_has() { [[ -x $commands[$1] ]] }

LIB=$HOMEBREW_PREFIX/lib
OPT=$HOMEBREW_PREFIX/opt

export ZSHELL_HOME=${${(%):-%x}:A:h}
export ZSH_CACHE_DIR="$HOME/.zsh_cache"
export HISTFILE="$HOME/.zsh_history"
export HISTSIZE=50000
export SAVEHIST=50000
export DEFAULT_USER=$(id -un)

export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
export SKIP_LINT_STAGED=true

export DISABLE_ERROR_REPORTING=1
export DISABLE_TELEMETRY=1
export DO_NOT_TRACK=1
export GH_TELEMETRY=false
export OMO_DISABLE_POSTHOG=1
export SE_AVOID_STATS=true
export QLTY_TELEMETRY=off
export CF_SEND_TELEMETRY=false

fpath=(
  $HOMEBREW_PREFIX/share/zsh/site-functions
  $HOMEBREW_PREFIX/share/zsh-completions
  $HOMEBREW_PREFIX/Cellar/zsh/*/share/zsh/functions(N)
  $fpath
)

bindkey -v

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey -M vicmd 'k' up-line-or-beginning-search
bindkey -M vicmd 'j' down-line-or-beginning-search

setopt extended_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_ignore_space
setopt inc_append_history
setopt share_history

 # Completion
unset GREP_OPTIONS
unsetopt correct_all
unsetopt correct
unsetopt equals
setopt auto_menu
setopt always_to_end
setopt complete_in_word
unsetopt flow_control
unsetopt menu_complete
zstyle ':completion:*:*:*:*:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z-_}={A-Za-z_-}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion::complete:*' use-cache 1
zstyle ':completion::complete:*' cache-path $ZSH_CACHE_DIR
zstyle ':completion:*' list-colors ''
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=0=01'

# RUBY_HOME=$OPT/ruby@3.4
# RUBY_GEMS_HOME=$LIB/ruby/gems/3.4.0

RUBY_HOME=$OPT/ruby@4
RUBY_GEMS_HOME=$LIB/ruby/gems/4.0.0

#NODE_HOME=$OPT/node@24
NODE_HOME=$OPT/node@26

POSTGRES_HOME=$OPT/postgresql@18

typeset -U path PATH

export PATH=$OPT/curl/bin:$OPT/openjdk/bin
export PATH=$PATH:$NODE_HOME/bin:$RUBY_HOME/bin:$RUBY_GEMS_HOME/bin:$POSTGRES_HOME/bin
export PATH=$PATH:$OPT/python/libexec/bin
export PATH=$PATH:$HOMEBREW_PREFIX/bin:$HOMEBREW_PREFIX/sbin
export PATH=$PATH:/usr/local/bin:/usr/bin:/bin:/usr/local/sbin:/usr/sbin:/sbin
# Not exported: DYLD_* leaks into every child process. Prefix it per-command
# when a native gem build needs it: DYLD_LIBRARY_PATH=$RUBY_DYLD_PATH gem install …
RUBY_DYLD_PATH=$RUBY_HOME/lib:$OPT/jemalloc/lib
export LDFLAGS="-L$OPT/curl/lib -L$RUBY_HOME/lib -L$POSTGRES_HOME/lib"
export CPPFLAGS="-I$OPT/curl/include -I$RUBY_HOME/include -I$POSTGRES_HOME/include -I$OPT/openjdk/include"
export MALLOC_ARENA_MAX=2
export RUBYOPT="-W0 --yjit --yjit-exec-mem-size=32 --yjit-call-threshold=120"
export PKG_CONFIG_PATH=$OPT/curl/lib/pkgconfig:$RUBY_HOME/lib/pkgconfig:$POSTGRES_HOME/lib/pkgconfig:$OPT/openssl@3/lib/pkgconfig
export GOPATH=$HOME/go
export LC_ALL="en_US.UTF-8"
export LANG="en_US.UTF-8"
export EDITOR="vim"
export HOMEBREW_NO_ANALYTICS=1
export PGGSSENCMODE=disable

source $ZSHELL_HOME/catppuccin

source $ZSHELL_HOME/functions
source $ZSHELL_HOME/zsh_aliases

[[ -t 0 ]] && stty -ixon

export STARSHIP_CONFIG="$ZSHELL_HOME/starship.toml"
_zshell_has starship && eval "$(starship init zsh)"
_zshell_has zoxide && eval "$(zoxide init zsh)"

ulimit -n 10240

source $ZSHELL_HOME/fzf.zsh
[ -s "$HOME/.scm_breeze/scm_breeze.sh" ] && source "$HOME/.scm_breeze/scm_breeze.sh"
[ -f "$HOME/Library/Application Support/org.dystroy.broot/launcher/bash/br" ] && source "$HOME/Library/Application Support/org.dystroy.broot/launcher/bash/br"

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=($HOME/.docker/completions $fpath)
autoload -Uz compinit
# Full rebuild at most once a day; -C trusts the existing dump the rest of the time.
_zcompdump_stale=($HOME/.zcompdump(N.mh+24))
if (( $#_zcompdump_stale )); then
  compinit
  touch $HOME/.zcompdump
else
  compinit -C
fi
unset _zcompdump_stale
# End of Docker CLI completions

for plugin in \
  $OPT/zsh-autosuggestions/share/zsh-autosuggestions/zsh-autosuggestions.zsh \
  $OPT/zsh-fast-syntax-highlighting/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
do
  [[ -f $plugin ]] && source $plugin
done
unset plugin

# Created by `pipx` on 2026-01-05 13:02:43
export PATH="$PATH:$HOME/.local/bin"
_zshell_has atuin && eval "$(atuin init zsh)"

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
