#!/bin/sh
# Uso: power.sh [logout|suspend|reboot|poweroff]   (senza argomenti: menu)

# systemctl con systemd, loginctl di elogind con sysVinit
ctl() {
    if [ -d /run/systemd/system ]; then
        exec systemctl "$1"
    else
        exec loginctl "$1"
    fi
}

action=${1:-}
if [ -z "$action" ]; then
    case $(printf '%s\n' Esci Riavvia Sospendi Spegni | rofi -dmenu -i -p "Vuoi davvero uscire?" -theme "$HOME/.config/openbox/rofi/theme.rasi") in
        Esci) action=logout ;;
        Riavvia) action=reboot ;;
        Sospendi) action=suspend ;;
        Spegni) action=poweroff ;;
    esac
fi

case $action in
    logout) exec openbox --exit ;;
    suspend|reboot|poweroff) ctl "$action" ;;
esac
