#!/bin/bash

if [ "$(id -u)" -eq 0 ]; then
    USR="root"
else
    USR="sudo"
fi


if ! command -v git &> /dev/null; then
    if [[ "$USR" == "root" ]]; then
        pacman -Syu
        pacman -S git
    else
        sudo pacman -Syu
        sudo pacman -S git
    fi
else
    echo "git installed on your device"
fi

if ! command -v jq &> /dev/null; then
    if [[ "$USR" == "root" ]]; then
        pacman -Syu
        pacman -S jq
    else
        sudo pacman -Syu
        sudo pacman -S jq
    fi
else
    echo "jq installed on your device"
fi

yay_url=$(jq -r '.yay_url' config.json)

if [[ "$yay_url" == "https://aur.archlinux.org/yay.git" ]]; then

    if ! command -v base-devel &> /dev/null; then
        if [[ "$USR" == root ]]; then
            pacman -Syu
            pacman -S base-devel
        else
            sudo pacman -Syu
            sudo pacman -S base-devel
        fi
    fi
    echo "cloning yay and configuration yay" 
    git clone "$yay_url"
    cd yay || cd yay-bin
    makepkg -si

fi