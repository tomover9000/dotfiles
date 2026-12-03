mkdir -pv ~/.dotfiles-backup
mv ~/.tmux.conf ~/.vimrc ~/.zshrc ~/.config/aerospace ~/.config/ghostty ~/.dotfiles-backup
cd ~/dotfiles
brew install stow
stow ghostty aerospace vim zsh tmux
