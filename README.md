# Zshell

![zshell: an effective zsh configuration](zshell.jpeg)

An effective zsh configuration for macOS with Homebrew: vi keybindings,
[starship](https://starship.rs) prompt, [fzf](https://github.com/junegunn/fzf)
pickers, [atuin](https://atuin.sh) history, [zoxide](https://github.com/ajeetdsouza/zoxide)
and a Catppuccin Mocha theme.

## Install

```sh
git clone https://github.com/filippoliverani/zshell.git ~/.zshell
~/.zshell/bootstrap
```

`bootstrap` installs the Homebrew formulae the configuration uses, links
`~/.zshrc` to this repository (an existing `~/.zshrc` is kept as
`~/.zshrc.pre-zshell`) and makes Homebrew's zsh the login shell. It is safe to
run again. The repository can live anywhere: `zshrc` finds its siblings through
the symlink.

## Layout

| File            | Purpose                                               |
| --------------- | ----------------------------------------------------- |
| `zshrc`         | Environment, history, completion, plugin loading      |
| `zsh_aliases`   | Aliases, including modern replacements for core tools |
| `functions`     | Shell functions (macOS network helpers, tmux, search) |
| `fzf.zsh`       | fzf key bindings and completion                       |
| `fzfrc`         | fzf options and colours                               |
| `catppuccin`    | Colours for bat, eza, completion and highlighting     |
| `starship.toml` | Prompt palette                                        |

## Make it yours

The toolchain versions (`RUBY_HOME`, `NODE_HOME`, `POSTGRES_HOME`) are pinned
near the top of the path section in `zshrc`; a version that is not installed
only adds a directory that does not exist to `PATH`. The `start-working` and
`stop-working` aliases at the bottom of `zsh_aliases` open the author's own
applications: edit the list or delete them.

Aliases replace `cat`, `ls`, `du`, `df`, `dig`, `man`, `ping`, `top` and `tree`
with the tools `bootstrap` installs. Prefix a command with `command` (or a
backslash) to reach the original.

## Test

```sh
./test
```
