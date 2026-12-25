# wivrn-builds

[WiVRn](https://github.com/WiVRn/WiVRn) as a finished package for Debian 13 and LMDE 7, used by [yakuda-connect](https://github.com/yakuda-stack/yakuda-connect). Unofficial, WiVRn itself is not from me.

[English](#english) · [Deutsch](#deutsch)

## English

**Install:** download `wivrn-debian13-amd64.deb` from the newest release, then

```bash
sudo apt install ./wivrn-debian13-amd64.deb
```

- Contains the server, the dashboard and `wivrnctl`. The source code is unchanged, license GPL-3.0.
- WiVRn does not start by itself at login.
- The app on the headset must have the same version as the server.
- Only for Debian 13 and LMDE 7. Ubuntu 26.04 and Mint 23 have the [PPA](https://launchpad.net/~lvra/+archive/ubuntu/wivrn).

**Updates:** GitHub looks for a new WiVRn version once a day, builds it, tests it on a clean Debian 13 and publishes it. If a test fails, nothing is published.

- Build now: Actions → build → Run workflow.
- Build the same version again with other settings: raise `PACKAGE_REVISION` in `settings.env`.
- GitHub pauses the daily check after 60 days without a change in the repository. Then click "Enable workflow" under Actions.

## Deutsch

**Installieren:** `wivrn-debian13-amd64.deb` aus dem neuesten Release laden, dann

```bash
sudo apt install ./wivrn-debian13-amd64.deb
```

- Enthält den Server, das Dashboard und `wivrnctl`. Der Quellcode ist unverändert, Lizenz GPL-3.0.
- WiVRn startet nicht von selbst beim Anmelden.
- Die App auf der Brille muss dieselbe Version haben wie der Server.
- Nur für Debian 13 und LMDE 7. Für Ubuntu 26.04 und Mint 23 gibt es das [PPA](https://launchpad.net/~lvra/+archive/ubuntu/wivrn).

**Updates:** GitHub schaut einmal am Tag nach einer neuen WiVRn-Version, baut sie, testet sie auf einem frischen Debian 13 und veröffentlicht sie. Klappt ein Test nicht, wird nichts veröffentlicht.

- Sofort bauen: Actions → build → Run workflow.
- Dieselbe Version mit anderen Einstellungen neu bauen: `PACKAGE_REVISION` in `settings.env` erhöhen.
- GitHub pausiert die tägliche Prüfung nach 60 Tagen ohne Änderung im Repo. Dann unter Actions auf „Enable workflow“ klicken.
