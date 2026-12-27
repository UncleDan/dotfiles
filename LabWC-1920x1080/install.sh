#!/bin/sh
# Installa questa configurazione su Debian 13 / MX Linux 25.
#
#   ./install.sh                 per l'utente corrente
#   sudo ./install.sh --skel     per tutti i nuovi utenti (/etc/skel), per la ISO
#   --no-packages                non installa i pacchetti
#
# I file gia' presenti e diversi vengono salvati come NOME.bak-DATA.
set -eu

here=$(cd "$(dirname "$0")" && pwd)
themes=$here/../LabWC-1920x1200
fontsrc=$here/../fonts/iosevka-charon
stamp=$(date +%Y%m%d-%H%M%S)
skel=no
packages=yes

for arg in "$@"; do
    case $arg in
        --skel) skel=yes ;;
        --no-packages) packages=no ;;
        *) sed -n '2,8s/^# \{0,1\}//p' "$0"; exit 1 ;;
    esac
done

if [ "$skel" = yes ]; then
    # DESTDIR serve a installare in un'altra radice, per esempio un chroot
    if [ -z "${DESTDIR:-}" ] && [ "$(id -u)" -ne 0 ]; then
        echo "--skel richiede i permessi di root (sudo)." >&2
        exit 1
    fi
    target=${DESTDIR:-}/etc/skel
    icons=${DESTDIR:-}/usr/share/icons
    fonts=${DESTDIR:-}/usr/local/share/fonts/iosevka-charon
else
    if [ "$(id -u)" -eq 0 ]; then
        echo "Senza --skel va eseguito come utente normale, non come root." >&2
        exit 1
    fi
    target=$HOME
    icons=$HOME/.icons
    fonts=$HOME/.local/share/fonts/iosevka-charon
fi

if [ "$packages" = yes ]; then
    if [ "$(id -u)" -eq 0 ]; then sudo=; else sudo=sudo; fi
    $sudo apt-get update
    # shellcheck disable=SC2046
    $sudo apt-get install -y $(cat "$here/packages.txt")
fi

(cd "$here/home" && find . -type f) | while IFS= read -r file; do
    src=$here/home/$file
    dst=$target/$file
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] && ! cmp -s "$src" "$dst"; then
        cp -p "$dst" "$dst.bak-$stamp"
        echo "Salvato: $dst.bak-$stamp"
    fi
    cp "$src" "$dst"
    case $file in
        */scripts/*) chmod 755 "$dst" ;;
        *) chmod 644 "$dst" ;;
    esac
done

# Icone e cursore: gli archivi stanno gia' nella cartella LabWC-1920x1200
mkdir -p "$icons"
for item in Haiku:Haiku-1.2.tar.gz capitaine-cursors-light:capitaine-cursors-light-r4.tar.gz; do
    name=${item%%:*}
    archive=$themes/${item#*:}
    if [ -d "$icons/$name" ]; then
        continue
    elif [ -f "$archive" ]; then
        tar -xzf "$archive" -C "$icons"
    else
        echo "Manca $archive: tema $name non installato." >&2
    fi
done

if [ -d "$fontsrc" ]; then
    mkdir -p "$fonts"
    for file in "$fontsrc"/*; do
        cp "$file" "$fonts/"
        chmod 644 "$fonts/${file##*/}"
    done
    # In un'altra radice la cache la rigenera il sistema di destinazione
    if [ -z "${DESTDIR:-}" ] && command -v fc-cache >/dev/null; then
        fc-cache -f "$fonts"
    fi
else
    echo "Manca $fontsrc: font non installato." >&2
fi

echo "Fatto: configurazione copiata in $target"
