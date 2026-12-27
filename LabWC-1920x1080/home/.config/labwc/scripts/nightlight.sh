#!/bin/sh
# Luce notturna: "toggle" la accende o spegne; stampa sempre l'icona di stato.
if [ "${1:-}" = toggle ]; then
    if pgrep -x gammastep >/dev/null; then
        pkill -x gammastep
    else
        gammastep -O 6000 >/dev/null 2>&1 &
    fi
    exit 0
fi

# Font Awesome 4.7: luna U+F186, sole U+F185
if pgrep -x gammastep >/dev/null; then
    printf '\357\206\206\n'
else
    printf '\357\206\205\n'
fi
