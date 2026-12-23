This is my personal nvim config. It has been configured mainly for C++ development on Linux and Windows.

# Installation

To install this Neovim configuration, simply clone the repo to your nvim configuration folder

__Linux__
```
git clone https://github.com/arrebarritra/nvim-config ~/.config/nvim
```

__Windows__
```
git clone https://github.com/arrebarritra/nvim-config %LOCALAPPDATA%\nvim
```

# Setup
1. Open `nvim`
1. Install all the plugins with `:Lazy restore`
1. Install LSPs, formatters, debuggers, etc. with `:MasonInstallAll`
1. Run `:checkhealth` and `:checkhealth Mason`
   - This will inform you whether there are any programs on the system missing for all the plugins to work correctly.

# Usage
Open `nvim --clean` and run `:Tutor` give you a tutorial on basic Neovim usage. In this config, many of the keybinds have been changed from the default. To learn the keybinds, run `:Telescope keybinds`. This will also show you some of the plugins that have been configured to be used with shortcuts.
