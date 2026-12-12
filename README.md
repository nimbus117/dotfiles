# Dev Environment Setup

Mac
---

### command line tools
```
xcode-select --install
```

### brew
```
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo "export PATH=/opt/homebrew/bin:$PATH" >> ~/.bash_profile && source ~/.bash_profile
```
```
brew install \
bat \
coreutils \
gnu-sed \
highlight \
neovim \
ranger \
ripgrep \
rustup \
tmux \
tree \
tree-sitter-cli \
wget \
zsh
```

### iterm2
```
brew install --cask iterm2
wget -P $TMPDIR https://raw.githubusercontent.com/catppuccin/iterm/refs/heads/main/colors/catppuccin-mocha.itermcolors
open "$TMPDIR"catppuccin-mocha.itermcolors
```

### oh-my-zsh
```
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

### tmux plugin manager
```
mkdir -p ~/.tmux/plugin
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

### powerlevel10k
```
git clone https://github.com/romkatv/powerlevel10k.git $ZSH_CUSTOM/themes/powerlevel10k
```

### automatically install meslo nerd font in iTerm2
```
p10k configure
```

### clone dotfiles
```
git clone https://github.com/nimbus117/dotfiles.git
./link.sh
```

### bat colorscheme
```
mkdir -p "$(bat --config-dir)/themes"
wget -P "$(bat --config-dir)/themes" https://github.com/catppuccin/bat/raw/main/themes/Catppuccin%20Mocha.tmTheme
bat cache --build
```

### install nvm
```
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
nvm install --lts
```

### Final steps
Exit and restart the terminal / log out and back in
Run tmux and install packages `prefix + I`
Open nvim and plugins should automatically install
Copy gitconfigUser snippet from `git/gitconfig` and fill in name and email

Linux
-----

Exceptions to the above on Linux

### packages

Use package manager instead of brew `sudo apt install bat build-essential curl git highlight ranger ripgrep tmux tree zsh`:

- rustup - `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`

- nvim - download latest [here](https://github.com/neovim/neovim) and add to PATH

- tree-sitter-cli download latest [here](https://github.com/tree-sitter/tree-sitter) and add to PATH


### alacritty

Use alacritty terminal instead of iterm2
```
sudo apt install alacritty

mkdir -p ~/.config/alacritty
curl -LO --output-dir ~/.config/alacritty https://github.com/catppuccin/alacritty/raw/main/catppuccin-mocha.toml

cd ~/.local/share/fonts
wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/RobotoMono.zip
unzip RobotoMono.zip -d RobotoMono
rm RobotoMono.zip
```

### bat colorscheme

Change bat to batcat in above commands
