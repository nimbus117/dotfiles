# Dev Environment Setup

Mac
---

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
```
```
wget -P $TMPDIR https://raw.githubusercontent.com/catppuccin/iterm/refs/heads/main/colors/catppuccin-mocha.itermcolors
open "$TMPDIR"catppuccin-mocha.itermcolors
```

### oh-my-zsh
```
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

### tmux plugin manager
```
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```
`prefix + I` to install.

### powerlevel10k
```
git clone https://github.com/romkatv/powerlevel10k.git $ZSH_CUSTOM/themes/powerlevel10k
```

### link dotfiles
```
./link.sh
```

### install meslo nerd font patched for powerlevel10k
```
p10k configure
```

### bat colorscheme
```
mkdir -p "$(cat --config-dir)/themes"
wget -P "$(cat --config-dir)/themes" https://github.com/catppuccin/bat/raw/main/themes/Catppuccin%20Mocha.tmTheme
cat cache --build
```

### install nvm
```
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
```

Linux
-----

Exceptions to the above on Linux

### packages

Use package manager instead of brew for above except:

- rustup - `curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh`

- nvim - download latest [here](https://github.com/neovim/neovim) and add to PATH

- tree-sitter-cli download latest [here](https://github.com/tree-sitter/tree-sitter) and add to PATH


### alacritty

Use alacritty terminal instead of iterm

- catppuccin `curl -LO --output-dir ~/.config/alacritty https://github.com/catppuccin/alacritty/raw/main/catppuccin-mocha.toml`

- download Meslo font from [here](https://www.nerdfonts.com/font-downloads) and install `MesloLGSNerdFontMono-Bold.ttf`, `MesloLGSNerdFontMono-BoldItalic.ttf`, `MesloLGSNerdFontMono-Italic.ttf`, `MesloLGSNerdFontMono-Regular.ttf` 

- uncomment alacritty config in `link.sh`
