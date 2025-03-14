#!/bin/sh
if [ ! -L ~/.zshrc ]; then
    mv ~/.zshrc ~/.zshrc.bak
fi
ln -s -F ~/.config/zsh/zshrc.zsh ~/.zshrc

if [ ! -L ~/.zprofile ]; then
    mv ~/.zprofile ~/.zprofile.bak
fi
ln -s -F ~/.config/zsh/zprofile.zsh ~/.zprofile

if [ ! -L ~/.p10k.zsh ]; then
    mv ~/.p10k.zsh ~/.p10k.zsh.bak
fi
ln -s -F ~/.config/zsh/p10k.zsh ~/.p10k.zsh

