# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Load all the work zsh config files
if [ -d ~/.config/work ]; then
    source ~/.config/work/*.zsh
fi

# Load all the global zsh config files
for file in ~/.config/zsh/*.zsh; do
    if [[ $file == *zprofile* ]]; then
        continue
    fi

    if [[ $file == *zshrc* ]]; then
        continue
    fi

    source $file
done

# Enable auto-suggestions and corrections
autoload -Uz compinit && compinit

# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)

# setup zoxide
eval "$(zoxide init zsh --cmd cd)"

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
