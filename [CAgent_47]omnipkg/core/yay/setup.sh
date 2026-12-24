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
fi

if ! command -v jq &> /dev/null; then
    if [[ "$USR" == "root" ]]; then
        pacman -Syu
        pacman -S jq
    else
        sudo pacman -Syu
        sudo pacman -S jq
    fi
fi

yay_url=$(jq -r '.yay_url' config.json)
