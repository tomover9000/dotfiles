mkdir -pv ~/.backup
mv ~/.tmux.conf ~/.vimrc ~/.zshrc ~/.config/aerospace ~/.config/ghostty ~/backup
cd ~/dotfiles
brew install stow
stow ghostty aerospace vim zsh tmux
