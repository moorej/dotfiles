#add weston to path
export PATH=$PATH:/Applications/WezTerm.app/Contents/MacOS

eval "$(/opt/homebrew/bin/brew shellenv)"
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
#
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${xdg_cache_home:-$home/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${xdg_cache_home:-$home/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Source omz setup
source $HOME/.config/zsh/omz.zsh

#
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Load all the work zsh config files
if [ -d ~/.config/work ]; then
    for file in ~/.config/work/*.zsh; do    
        source $file
    done
fi

# Load all the global zsh config files
for file in ~/.config/zsh/*.zsh; do
    if [[ $file == *omz* ]]; then
        continue
    fi

    # if [[ $file == *p10k* ]]; then
    #     continue
    # fi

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

#setup pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

#setup postgres
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

#setup rancher
export RANCHER_PATH="$HOME/.rd/bin"
[[ -d $RANCHER_PATH ]] && export PATH="$RANCHER_PATH:$PATH"

# setup sdkman
#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
