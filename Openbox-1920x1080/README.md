# LX Smoothhound – Openbox 1920x1080

Sessione **Xorg** per LX Smoothhound, basata su MX Linux 25 / Debian 13. È la gemella
di [LabWC-1920x1080](../LabWC-1920x1080): stessi colori, menu e scorciatoie.

Derivata da [LabWC-1920x1200](../LabWC-1920x1200) di Riccardo Palombo (licenza MIT).

> **Da provare:** sintassi e opzioni sono state confrontate con le versioni di
> Debian 13, ma la sessione non è ancora stata avviata su una macchina reale.

## Installazione

Serve l'intero repository: icone e cursore vengono presi da `LabWC-1920x1200`, il font da
[`fonts/iosevka-charon`](../fonts/iosevka-charon).

```sh
cd Openbox-1920x1080
sh install.sh
```

Poi esci e scegli **Openbox** nella schermata di accesso. I file già presenti e
diversi vengono salvati come `NOME.bak-DATA`.

### Per la ISO di LX Smoothhound

Copia la configurazione in `/etc/skel`, i temi in `/usr/share/icons` e il font in
`/usr/local/share/fonts`, così vale per tutti i nuovi utenti:

```sh
sudo sh install.sh --skel
```

I file in comune tra le due configurazioni sono identici: si possono installare
entrambe, e la scelta tra Wayland e Xorg si fa a ogni accesso.

## Componenti

| Ruolo | Programma | In LabWC |
|---|---|---|
| Finestre | openbox | labwc |
| Barra | tint2 | waybar |
| Ricerca app | rofi | tofi |
| Terminale | xterm | foot |
| Notifiche | dunst | mako |
| Sfondo | feh | swaybg |
| Volume | volumeicon | waybar |
| Luce notturna | gammastep | gammastep |


L'elenco completo è in [packages.txt](packages.txt): sono tutti pacchetti di Debian 13.
Il font è Iosevka Charon (Charon Mono nel terminale), da Google Fonts con licenza
[OFL](../fonts/iosevka-charon/OFL.txt).

## Uso

Il **clic destro sul desktop** apre il menu. *Applicazioni* viene riletto dai file
`.desktop` a ogni apertura, quindi un programma appena installato compare subito.

| Tasti | Azione |
|---|---|
| `Win+Spazio` | Cerca e avvia un'app |
| `Win+Invio` | Terminale |
| `Win+E` | File |
| `Alt+Tab`, `Win+Tab` | Cambia finestra |
| `Alt+F4`, `Win+Shift+Q` | Chiude la finestra |
| `Win+←/→` | Affianca a metà schermo |
| `Win+↑` / `Win+↓` | Ingrandisce / riduce |
| `Win+Shift+frecce` | Un quarto di schermo |
| `Win+F` | Schermo intero |
| `Win+1…4` | Cambia desktop (con `Shift` ci sposta la finestra) |
| `Win+Shift+E` | Esci, riavvia, sospendi, spegni |
| `Stamp` | Schermata in `Immagini/Screenshot` |

## Differenze dalla sessione LabWC

- L'orologio è a destra, non al centro, e la barra tocca i bordi dello schermo.
- Openbox non affianca le finestre trascinandole ai bordi: si usano i tasti.
- `Alt+Tab` mostra l'elenco delle finestre, senza anteprima.

## Note

- La tastiera è quella scelta durante l'installazione del sistema.
- In xterm si copia e incolla con `Ctrl+Shift+C` e `Ctrl+Shift+V`.
