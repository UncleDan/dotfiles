#!/usr/bin/env python3
"""Menu a categorie (pipe menu) dai file .desktop, per LabWC e Openbox."""
import argparse
import os
import re
import shutil
from xml.sax.saxutils import escape, quoteattr

# Categoria freedesktop -> voce di menu; vince la prima che corrisponde.
CATEGORIES = (
    ("Settings", "Impostazioni"),
    ("System", "Sistema"),
    ("Development", "Sviluppo"),
    ("Education", "Istruzione"),
    ("Science", "Istruzione"),
    ("Game", "Giochi"),
    ("Graphics", "Grafica"),
    ("Network", "Internet"),
    ("AudioVideo", "Audio e video"),
    ("Audio", "Audio e video"),
    ("Video", "Audio e video"),
    ("Office", "Ufficio"),
    ("Utility", "Accessori"),
)
OTHER = "Altro"


def data_dirs():
    home = os.environ.get("XDG_DATA_HOME") or os.path.expanduser("~/.local/share")
    system = os.environ.get("XDG_DATA_DIRS") or "/usr/local/share:/usr/share"
    return [home, *system.split(os.pathsep)]


def read_entry(path):
    entry, active = {}, False
    with open(path, encoding="utf-8", errors="replace") as handle:
        for line in handle:
            line = line.strip()
            if line.startswith("["):
                active = line == "[Desktop Entry]"
            elif active and "=" in line and not line.startswith("#"):
                key, value = line.split("=", 1)
                entry.setdefault(key.strip(), value.strip())
    return entry


def split_list(value):
    return [item for item in value.split(";") if item]


def visible(entry, desktops):
    if entry.get("Type") != "Application" or not entry.get("Exec"):
        return False
    if "true" in (entry.get("NoDisplay", "").lower(), entry.get("Hidden", "").lower()):
        return False
    only = split_list(entry.get("OnlyShowIn", ""))
    if only and not desktops.intersection(only):
        return False
    if desktops.intersection(split_list(entry.get("NotShowIn", ""))):
        return False
    try_exec = entry.get("TryExec")
    return not try_exec or shutil.which(try_exec) is not None


def localized_name(entry, lang):
    for suffix in (lang, lang.split("_")[0]):
        if suffix and entry.get(f"Name[{suffix}]"):
            return entry[f"Name[{suffix}]"]
    return entry.get("Name", "")


def command(entry, terminal):
    # Toglie i segnaposto (%u, %F...) e riduce %% a %.
    cmd = re.sub(r"%(.)", lambda m: "%" if m[1] == "%" else "", entry["Exec"])
    cmd = cmd.replace("\\\\", "\\").strip()
    return f"{terminal} {cmd}" if entry.get("Terminal", "").lower() == "true" else cmd


def collect(terminal, lang, desktops):
    seen, menu = set(), {}
    for base in data_dirs():
        root = os.path.join(base, "applications")
        for folder, _, files in os.walk(root):
            for name in files:
                if not name.endswith(".desktop"):
                    continue
                path = os.path.join(folder, name)
                app_id = os.path.relpath(path, root).replace(os.sep, "-")
                if app_id in seen:  # la copia dell'utente prevale
                    continue
                seen.add(app_id)
                try:
                    entry = read_entry(path)
                except OSError:
                    continue
                label = localized_name(entry, lang)
                if not label or not visible(entry, desktops):
                    continue
                cats = split_list(entry.get("Categories", ""))
                group = next((g for c, g in CATEGORIES if c in cats), OTHER)
                menu.setdefault(group, []).append((label, command(entry, terminal)))
    return menu


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--terminal", default="x-terminal-emulator -e")
    args = parser.parse_args()

    lang = (os.environ.get("LC_ALL") or os.environ.get("LC_MESSAGES")
            or os.environ.get("LANG") or "").split(".")[0].split("@")[0]
    desktops = set(filter(None, os.environ.get("XDG_CURRENT_DESKTOP", "").split(":")))
    menu = collect(args.terminal, lang, desktops)

    out = ['<?xml version="1.0" encoding="UTF-8"?>', "<openbox_pipe_menu>"]
    for group in sorted(menu, key=lambda g: (g == OTHER, g)):
        out.append(f"<menu id={quoteattr('apps-' + group)} label={quoteattr(group)}>")
        for label, cmd in sorted(menu[group], key=lambda item: item[0].casefold()):
            out.append(f"<item label={quoteattr(label)}><action name=\"Execute\">"
                       f"<command>{escape(cmd)}</command></action></item>")
        out.append("</menu>")
    if not menu:
        out.append('<item label="Nessuna applicazione trovata"/>')
    out.append("</openbox_pipe_menu>")
    os.write(1, ("\n".join(out) + "\n").encode("utf-8"))


if __name__ == "__main__":
    main()
