#!/bin/sh
# Luce notturna: on | toggle; senza argomenti stampa l'icona di stato.
# Su Xorg gammastep imposta il colore ed esce, quindi lo stato va in un file.
state=${XDG_RUNTIME_DIR:-/tmp}/lx-nightlight-$(id -u)

on() { gammastep -m randr -P -O 6000 >/dev/null 2>&1 && : > "$state"; }
off() { gammastep -m randr -x >/dev/null 2>&1; rm -f "$state"; }

case ${1:-} in
    on) on ;;
    toggle) if [ -e "$state" ]; then off; else on; fi ;;
    # Font Awesome 4.7: luna U+F186, sole U+F185
    *) if [ -e "$state" ]; then printf '\357\206\206\n'; else printf '\357\206\205\n'; fi ;;
esac
