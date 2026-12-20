#!/usr/bin/env bash
# rofi の script モード用: 引数なしで項目一覧を出力し、選ばれた項目名を引数に再度呼ばれる

set -euo pipefail

declare -Ar menu=(
    ['Lock']='swaylock -f -c 000000'
    ['Logout']='swaymsg exit'
    ['PowerOff']='systemctl poweroff'
    ['Reboot']='systemctl reboot'
)

if [[ $# -eq 0 ]]; then
    printf '%s\n' "${!menu[@]}"
else
    eval "${menu[$1]}"
fi
