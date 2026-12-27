# MX Smoothhound – LabWC 1920x1080

Sessione **Wayland** per MX Smoothhound, basata su MX Linux 25 / Debian 13. La
gemella per Xorg è [Openbox-1920x1080](../Openbox-1920x1080).

Derivata da [LabWC-1920x1200](../LabWC-1920x1200) di Riccardo Palombo (licenza MIT).

> **Da provare:** sintassi e opzioni sono state confrontate con le versioni di
> Debian 13, ma la sessione non è ancora stata avviata su una macchina reale.

## Installazione

Serve l'intero repository: icone e cursore vengono presi da `LabWC-1920x1200`, il font da
[`fonts/iosevka`](../fonts/iosevka).

```sh
cd LabWC-1920x1080
sh install.sh
```

Poi esci e scegli **labwc** nella schermata di accesso. I file già presenti e
diversi vengono salvati come `NOME.bak-DATA`.

### Per la ISO di MX Smoothhound

Copia la configurazione in `/etc/skel`, i temi in `/usr/share/icons` e il font in
`/usr/local/share/fonts`, così vale per tutti i nuovi utenti:

```sh
sudo sh install.sh --skel
```

I file in comune tra le due configurazioni sono identici: si possono installare
entrambe, e la scelta tra Wayland e Xorg si fa a ogni accesso.

## Componenti

| Ruolo | Programma |
|---|---|
| Finestre | labwc |
| Barra | waybar |
| Ricerca app | tofi |
| Terminale | foot |
| File | PCManFM |
| Browser | Firefox ESR |
| Notifiche | mako |
| Luce notturna | gammastep |

Altre app adatte a PC vecchi sono in [MX-Smoothhound-app.md](../MX-Smoothhound-app.md).

L'elenco completo è in [packages.txt](packages.txt): sono tutti pacchetti di Debian 13.
Il font è [Iosevka](https://github.com/be5invis/Iosevka) 34.10.0 (Iosevka Term nel
terminale), con licenza [OFL](../fonts/iosevka/LICENSE.md).

## Uso

Il pulsante **Start** a sinistra nella barra, `Alt+F1` o il **clic destro sul desktop**
aprono il menu. *Applicazioni* viene riletto dai file
`.desktop` a ogni apertura, quindi un programma appena installato compare subito.

| Tasti | Azione |
|---|---|
| `Alt+F1` | Menu Start |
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

## Differenze dall'originale 1920x1200

- Aggiunti menu Start, tray, volume, `Alt+Tab`, `Alt+F4` e `Win+E`.
- Il focus segue il clic, non il mouse; *ingrandisci* massimizza davvero.
- Niente sospensione automatica (su una live fermerebbe l'installazione): dopo 10
  minuti si spegne solo lo schermo. La luminosità non viene più forzata al 40%.
- Iosevka è incluso nel repository, perché manca in Debian 13.
- Icone limitate a Font Awesome 4.7, la versione di Debian 13.
- Spegnimento e sospensione funzionano sia con systemd sia con sysVinit.
- Tolte le parti personali (NordVPN, criptovalute, diario).

## Note

- La tastiera è italiana: si cambia in `~/.config/labwc/environment`.
- Lo sfondo si adatta anche ad altre risoluzioni.
