#!/bin/bash

echo 'installing rosetta to speed up the nix linux builder'
softwareupdate --install-rosetta

echo 'changing default shell to fish'
chsh -s $(which fish)

echo 'softlinking ApplicationSupport'
ln -s ~/Library/Application\ Support ~/Library/ApplicationSupport


# NOTE: pmset -a applies to all, -b to just battery power, and -c to charger power
# sudo pmset -a autopoweroff 0 # does not apply on your laptop
# sudo pmset -a destroyfvkeyonstandby 1 # secure, but inconvenient
# sudo pmset -a hibernatemode 25 # left on 3 for convenience, but key will only be evicted when set to 25
sudo pmset -a disksleep 10 # minutes
sudo pmset -a displaysleep 5 # minutes
sudo pmset -a highstandbythreshold 30 # 30% battery remaining
sudo pmset -a powernap 0
sudo pmset -a standby 1
sudo pmset -a standbydelayhigh 3600 # seconds until memory is powered off
sudo pmset -a standbydelaylow 600 # seconds
sudo pmset -a womp 0 # do not wake for network access

echo 'installing xcode command line tools'
xcode-select --install

echo 'installing fisher to ensure post-install hook'
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source \
    && fisher install jorgebucaran/fisher \
    && fisher install \
        patrickf1/fzf.fish \
        patrickf1/colored_man_pages.fish \
        oh-my-fish/plugin-extract

# install spectre_oxi (after installing nvim plugins)
cd ~/.local/share/nvim/lazy/nvim-spectre
./build.sh nvim-oxi
# for reference, on darwin this basically just does:
# cd spectre_oxi
# cargo build --release
# cp target/release/libspectre_oxi.dylib ../lua/spectre_oxi.so

echo 'adding SSH keys to agent'
ssh-add --apple-use-keychain ~/.ssh/id_ed25519

echo 'init and update podman machine settings'
podman machine init --cpus 4 --disk-size 100 --memory 8192

# copy your NvimLauncher.app to /Applications/ on your new machine
# This is simply applescript to run a shell script, which contains:
#
# open -na Ghostty --args -e fish -l -c "nvim '$1'"
#
# previously, for alacritty, you were using:
#
# for f in "$@"
# do
# 	alacritty -e nvim "$f"
# done
#
# if you get PATH errors first run:
# PATH=/run/current-system/sw/bin:/opt/homebrew/bin:$PATH

# Set keybindings for Mission Control (switch spaces with ctrl + alt N/E)
# Set application keybinding for Fill (cmd + shift F)

# manually add your terminal to System Settings > Privacy & Security > Developer Tools
# manually add your terminal to System Settings > Privacy & Security > App Management

# In Arq setup, import your excludes from ~/.config/arq/yyyymmdd-arq-mp-backup-exclusions.json 

# Manually add Alfred workflows for currency, conversion, etc.
