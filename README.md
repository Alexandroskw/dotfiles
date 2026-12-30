# My configuration of **Neovim**, **Tmux**, **Fastfetch** and **Alacritty** (**dotfiles**)

This is my personal configuration of **Neovim**, **Tmux**, **Fastfetch** and **Alacrity**. I already had a repository of my *Neovim* configuration but I didn't include the other config files and is so frustrating to me copy and paste in a USB all the files or 
something like that. So I decided to make a (new) repository with all my dotfiles, and here we are! All organized and in their own section. Only you need a `stow` command nothing more nothing less.

---

> [!CAUTION]
> Before you use this config files, it's a good practice to do a backup for your own config in case you wanna go back to them. Once you did a backup file now you can use this dotfiles.

First you need to install `Neovim`, `Alacritty`, `Tmux`, `Fastfetch` and `stow`.

For **Debian**:
```bash
sudo apt-get install neovim alacritty tmux stow fastfetch
```

For **Fedora**:
```bash
sudo dnf install neovim alacritty tmux stow fastfetch
```

> Just install all the packages with the packet manager of your distro. \
> Once you already install all the dependencies clone the repository with `git clone` and go inside the repo.

```bash
cd dotfiles
```

Using the `stow` command:
```bash
stow nvim
stow alacritty
stow tmux
stow ff
```

> [!TIP]
> For a better practice you can use: `stow -d ~/dotfiles <package>` to avoiding any issue.

## "I don't wanna your config files, they suck! How I can go back to my previous configuration?"

If you wanna go back to your previous configuration you can use:
```bash
git restore .
```

For restoring the *all* configuration files. But if you only wanna restore one of them you can use:
```bash
git restore nvim
```

And you have it! You restore your last config.

## Updating the configuration

If I made some changes in the files, for update the configuration you need to do the next steps.

- Go to the repo:
```bash
cd ~/dotfiles
```

- `pull` the changes:
```bash
git pull
```

- Upgrade the *symlinks*:
```bash
stow -R nvim alacritty tmux ff
```

Now you have the most recient updates.

> [!IMPORTANT]
> If you did some local changes, first use the `stash` command to *stash* the changes before you `pull` the repository. This will avoid any conflicts with Git.

### Important Considerations
1. Install [`tpm` (*Tmux Plugin Manager*)](https://github.com/tmux-plugins/tpm).
   - Once you installed the `tpm` use `<prefix> + I` for install all the plugins.
2. Now **Neovim** uses Lazy.nvim as plugin manager, only type the command `:Lazy` and install all the plugins.
3. Like the first step, you need to clone the [themes repository](https://github.com/alacritty/alacritty-theme) and follow the instructions. 
4. The scripts are for `bash` shell not for `zsh`. Just have to make some changes to the script for avoid some issues at the execution of the script (like changing the packet manager of your distro).
5. For the `.bashrc` you need to install [Starship](https://github.com/starship/starship) framework prompt. (See the documentation for your distro).
