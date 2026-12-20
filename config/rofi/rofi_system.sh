#!/usr/bin/env bash

set -euCo pipefail

function main() {
    local -Ar menu=(
        ['Lock']='swaylock -f -c 000000'
        ['Logout']='echo "Logout"'
        ['PowerOff']='systemctl poweroff'
        ['Reboot']='systemctl reboot'
    )

    local -r IFS=$'\n'
    [[ $# -ne 0 ]] && eval "${menu[$1]}" || "${!menu[*]}"
}

main $@
