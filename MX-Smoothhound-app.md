# MX Smoothhound – App incluse e consigliate

[MX Smoothhound](https://github.com/UncleDan/build-iso-mx/tree/smoothhound-25.4.1) è
una versione minimale e non ufficiale di MX Linux 25.4.1, ancora in fase ALPHA, con due
sessioni: LabWC (Wayland) e Openbox (Xorg). Il collegamento porta ai sorgenti con cui
si costruisce la ISO
([descrizione in inglese](https://github.com/UncleDan/build-iso-mx/blob/smoothhound-25.4.1/README-SMOOTHHOUND.md)).

È pensato per PC **vecchi ma non vecchissimi**: abbastanza potenti per un browser
moderno e per programmi grafici leggeri, senza dover ripiegare sul terminale. Tutti i
pacchetti indicati sono in Debian 13, tranne VSCodium.

## Preinstallate

### Voci del menu Start

| Voce del menu | App | Pacchetto |
|---|---|---|
| File (anche `Win+E`) | PCManFM | `pcmanfm` |
| Browser | Firefox ESR | `firefox-esr` |
| Terminale | foot (LabWC), xterm (Openbox) | `foot`, `xterm` |
| Cerca e avvia | tofi (LabWC), rofi (Openbox) | `tofi`, `rofi` |

*Browser* apre il browser predefinito del sistema (`x-www-browser`): se ne installi
un altro, lo scegli con `sudo update-alternatives --config x-www-browser`.

### Altre app

| Uso | App | Pacchetto | Come si apre |
|---|---|---|---|
| Email | Sylpheed | `sylpheed` | Applicazioni → Internet |
| Video e musica | mpv | `mpv` | Applicazioni → Audio e video |
| Immagini | imv | `imv` | Aprendo un'immagine da PCManFM |
| Testo | micro | `micro` | Applicazioni → Sviluppo, o `micro` nel terminale |
| Chiavette USB | udiskie | `udiskie` | Parte da solo con entrambe le sessioni |
| Autonomia dei portatili | TLP | `tlp` | Lavora in background; sui PC fissi non serve |
| Scrittura senza distrazioni | WordGrinder | `wordgrinder` | `wordgrinder` nel terminale |
| Git | lazygit | `lazygit` | `lazygit` nel terminale |

### Strumenti di MX

Ci sono solo l'installer, MX Snapshot e MX Pulizie, in Applicazioni → Sistema.

## Da installare a parte: VSCodium

[VSCodium](https://vscodium.com/) è Code - OSS già compilato, senza marchio e
telemetria di Microsoft. Non è preinstallato perché è pesante: circa 150 MB da
scaricare e 630 MB sul disco. MX Smoothhound ha uno script che lo installa:

```sh
install-vscodium
```

Lo script (`/usr/local/bin/install-vscodium`) chiede la password, controlla lo spazio
libero e la chiave del repository, aggiunge il repository del progetto e installa il
pacchetto `codium`. Da lì in poi VSCodium si aggiorna con `apt` come il resto, e si
trova in Applicazioni → Sviluppo.

## Senza la ISO

Chi usa solo le configurazioni di questo repository su un altro sistema Debian 13 può
installare le stesse app così:

```sh
sudo apt install sylpheed mpv imv micro udiskie tlp wordgrinder lazygit
```

In questo caso udiskie va avviato con la sessione, aggiungendo
`udiskie --smart-tray &` al file `autostart` di LabWC o di Openbox.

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

- Le app da terminale affiancano quelle grafiche, che l'hardware previsto regge.
- Un solo gestore file, PCManFM: Nemo porta con sé più componenti di Cinnamon.
- Helix, vim e neomutt sono esclusi perché richiedono più tempo per impararli.

## Fonti

- [Dotfiles di Riccardo Palombo](https://github.com/RiccardoPP/dotfiles)
- [Il restauro dell'HP Mini 5103](https://riccardo.im/articoli/restauro-portatile-linux/)
- [Come costruire un laptop, HP Mini 5101](https://riccardo.im/articoli/costruire-laptop-portatile/)
- [Appunti di Alpine Linux in RAM](https://pressappoco.it/27)
- Video: [Eee PC](https://www.youtube.com/watch?v=-sMsHLxLWgs) (browser ed email da 8:45),
  [ThinkPad X230](https://youtu.be/dDHz008pwGQ), [Lenovo H50](https://youtu.be/zsdxXwmFOOA)
