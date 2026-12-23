#!/bin/zsh
# fzf shell integration, sourced by zshrc.

_zshell_has fzf || return

export FZF_DEFAULT_OPTS_FILE="$ZSHELL_HOME/fzfrc"

# --no-ignore keeps gitignored files (.env, master.key) reachable, the noisy ones are pruned by hand.
_fzf_fd_opts=(--hidden --follow --no-ignore --exclude .git --exclude node_modules --exclude public/storage)
_fzf_preview='[[ -d {} ]] && eza --tree --level=2 --icons=always --color=always {} || bat --color=always --style=numbers --line-range=:500 {}'

export FZF_DEFAULT_COMMAND="fd --type f ${_fzf_fd_opts[*]}"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--border-label=' 󰈔 Files ' --preview='$_fzf_preview'"
export FZF_ALT_C_COMMAND="fd --type d ${_fzf_fd_opts[*]}"
export FZF_ALT_C_OPTS="--border-label=' 󰉋 Directories ' --preview='eza --tree --level=2 --icons=always --color=always {}'"
# Ctrl-R belongs to atuin, an empty command skips fzf's history widget.
export FZF_CTRL_R_COMMAND=

_fzf_compgen_path() {
  fd ${_fzf_fd_opts[@]} . "$1"
}

_fzf_compgen_dir() {
  fd --type d ${_fzf_fd_opts[@]} . "$1"
}

_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd) fzf --preview 'eza --tree --level=2 --icons=always --color=always {}' "$@" ;;
    export|unset) fzf --preview "eval 'echo \$'{}" "$@" ;;
    kill|ssh|telnet) fzf "$@" ;;
    *) fzf --preview "$_fzf_preview" "$@" ;;
  esac
}

source <(fzf --zsh)
