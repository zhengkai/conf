if [ -n "$LC_TMUX" ] && [ -z "$TMUX" ]; then
	~/conf/bin/tmu
fi

source ~/conf/zsh/alias.zsh

WORK_ROOT="/www"
if [ -f ~/.config/env ]; then
	source ~/.config/env
fi

source ~/conf/zsh/prompt.zsh
source ~/conf/zsh/vi.zsh
source ~/conf/zsh/export.zsh
source ~/conf/zsh/timer.zsh
source ~/conf/zsh/fzf.zsh

setopt share_history
setopt inc_append_history
setopt autocd
setopt ignoreeof

alias -s {html,scss,css,go,ts,json,nix,lua,ini,yml,yaml}=nvim

if [ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then

	. /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

	# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/root.md
	ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=154,underline'
	ZSH_HIGHLIGHT_STYLES[precommand]='fg=154,underline'
	ZSH_HIGHLIGHT_STYLES[arg0]='fg=154'
	ZSH_HIGHLIGHT_STYLES[alias]='fg=154,bg=235'
	ZSH_HIGHLIGHT_STYLES[path]='fg=49'
	ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=214'
	ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=199,bold'
fi

if [ -d "$WORK_ROOT" ] && [ -r "$WORK_ROOT" ]; then
	cd "$WORK_ROOT"
fi

# 将 sudo vi 纠正为 sudoedit
function sudo_vi_to_sudoedit() {
    BUFFER=${BUFFER/#sudo vi /sudoedit }
    zle .accept-line
}
zle -N accept-line sudo_vi_to_sudoedit

tabs 4
