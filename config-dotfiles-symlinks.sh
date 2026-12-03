git clone https://github.com/tomover9000/dotfiles.git ~/dotfiles
mkdir -pv ~/.dotfiles-backup
mv ~/.tmux.conf ~/.vimrc ~/.zshrc ~/.config/aerospace ~/.config/ghostty ~/.dotfiles-backup
cd ~/dotfiles
brew install stow
stow ghostty aerospace vim zsh tmux
