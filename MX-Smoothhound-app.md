# MX Smoothhound – App consigliate

MX Smoothhound è pensato per PC **vecchi ma non vecchissimi**: abbastanza potenti
per un browser moderno e per programmi grafici leggeri, senza dover ripiegare sul
terminale. Tutti i pacchetti indicati sono in Debian 13.

## Già incluso

Di serie ci sono solo le app senza cui una voce del menu Start non funzionerebbe:

| Voce del menu | App | Pacchetto |
|---|---|---|
| File (anche `Win+E`) | PCManFM | `pcmanfm` |
| Browser | Firefox ESR | `firefox-esr` |
| Terminale | foot (LabWC), xterm (Openbox) | `foot`, `xterm` |
| Cerca e avvia | tofi (LabWC), rofi (Openbox) | `tofi`, `rofi` |

*Browser* apre il browser predefinito del sistema (`x-www-browser`): se ne installi
un altro, lo scegli con `sudo update-alternatives --config x-www-browser`.

## Suggerite, da installare a parte

| Uso | App | Pacchetto | Perché |
|---|---|---|---|
| Email | Sylpheed | `sylpheed` | Client grafico leggero |
| Video e musica | mpv | `mpv` | Essenziale, si comanda da tastiera |
| Immagini | imv | `imv` | Visualizzatore minimale, per Wayland e per X11 |
| Testo | micro | `micro` | Editor da terminale con le scorciatoie abituali (`Ctrl+S`, `Ctrl+C`, `Ctrl+V`) |
| Chiavette USB | udiskie | `udiskie` | Monta i dischi da solo; va avviato con la sessione |

```sh
sudo apt install sylpheed mpv imv micro udiskie
```

### Facoltative

| App | Pacchetto | Quando serve |
|---|---|---|
| TLP | `tlp` | Solo sui portatili, per l'autonomia |
| WordGrinder | `wordgrinder` | Per scrivere testi nel terminale, senza distrazioni |
| lazygit | `lazygit` | Per chi usa Git |

## Che cosa usa Riccardo Palombo

Palombo non ha pubblicato, per quanto trovato, una lista di app consigliate. Questo
riassunto è **dedotto** dai suoi dotfiles, dagli articoli e dalle descrizioni dei
video (consultati il 27 dicembre 2026; i video non sono stati guardati).

| Computer | Sistema e finestre | App |
|---|---|---|
| HP Mini 5101 e 5103 (Atom, 10") | Void Linux, i3 | urxvt, dmenu, lf, micro, vim, WordGrinder, w3m, feh, lazygit, TLP |
| Asus Eee PC 1025C (Atom N2800, 3 GB) | Alpine a 32 bit, LabWC | foot, tofi, Firefox, Sylpheed, neomutt, PCManFM, micro, Helix, WordGrinder, mpv, imv, udiskie, lazygit, TLP |
| ThinkPad X230 (8 GB) | Alpine in RAM, LabWC | foot, tofi, Firefox, PCManFM, micro, imv, lazygit, TLP |
| Lenovo H50 | Arch o altra distribuzione con systemd, LabWC | foot, tofi, Firefox, Sylpheed, Nemo, WordGrinder |

Che cosa se ne ricava:

- **Più il PC è vecchio, più usa il terminale.** Sull'HP Mini 5103 (2 GB) apre a volte
  Firefox o PCManFM, ma cerca di evitare ciò che non gira nel terminale.
- **Appena l'hardware lo permette passa ad app grafiche leggere**: Firefox e PCManFM
  sono la costante delle configurazioni LabWC. È la fascia di MX Smoothhound.
- **Tiene Firefox anche sui PC lenti**, ma ne disattiva la cache; sull'X230 indica
  anche come spostare il profilo in RAM.
- **Con LabWC la base resta la stessa**: waybar, tofi, foot e mako, con icone Haiku.
- Una sua Alpine in RAM con LabWC, Firefox, PCManFM, tofi, foot e Code OSS occupa
  circa 1,6 GB di memoria interna, su un Chromebook con 4 GB di RAM.
- Nella configurazione più recente, per un mini PC, usa PCManFM-Qt, Fuzzel e
  l'editor Gram.

## Differenze rispetto a Palombo

- Le app da terminale sono facoltative, perché l'hardware previsto regge quelle grafiche.
- Un solo gestore file, PCManFM: Nemo porta con sé più componenti di Cinnamon.
- Helix, vim e neomutt sono esclusi perché richiedono più tempo per impararli.

## Fonti

- [Dotfiles di Riccardo Palombo](https://github.com/RiccardoPP/dotfiles)
- [Il restauro dell'HP Mini 5103](https://riccardo.im/articoli/restauro-portatile-linux/)
- [Come costruire un laptop, HP Mini 5101](https://riccardo.im/articoli/costruire-laptop-portatile/)
- [Appunti di Alpine Linux in RAM](https://pressappoco.it/27)
- Video: [Eee PC](https://www.youtube.com/watch?v=-sMsHLxLWgs) (browser ed email da 8:45),
  [ThinkPad X230](https://youtu.be/dDHz008pwGQ), [Lenovo H50](https://youtu.be/zsdxXwmFOOA)
