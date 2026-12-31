#! /usr/bin/bash

# 1. Install Packages
#     a. Update System
#     b. Install "packages.txt"
# 2. Copy Config Files
#     a. Copy DotFile Folders
#     b. Copy Lone Files
# 3. Install Per Package Tools

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"

echo
echo "======================================="
echo "                                       "
echo "             Broadsword                "
echo "                                       "
echo "======================================="
echo
echo "Begining Task [1/3] - Install Packages"
echo
echo "--Updating Packages"
sudo pacman -Syu
echo
echo "--Installing Packages"
sudo pacman -Sv --needed - < "../packages/packages.txt"
echo
echo "Task [1/3] Complete!"
echo
echo "Begining Task [2/3] - Copy Configs"
echo "--Target Config Directory: $CONFIG_DIR"









