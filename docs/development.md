# Working on the code

## Run it

```sh
sudo apt install python3-gi gir1.2-gtk-4.0 gir1.2-adw-1 gir1.2-webkit-6.0 \
  gir1.2-javascriptcoregtk-6.0 gir1.2-ecal-2.0 gir1.2-edataserver-1.2 evolution-data-server
git clone https://github.com/tnourjiabdellah/tnourji-calendar.git
cd tnourji-calendar
./build-deb.sh                        # makes dist/tnourji-calendar_VERSION_all.deb
sudo apt install ./dist/*.deb
node --test tests/parser.test.js      # tests how notes are read
```

To try changes without installing again: `TNOURJI_SHARE="$PWD/src" /usr/bin/python3 src/tnourji-calendar`. On Ubuntu 24.04 this may be blocked, because the permission in `data/tnourji-calendar.apparmor` covers only the installed app.

## How it fits together

```
src/index.html         the interface, and the code that reads notes
      |  messages
src/tnourji-calendar   the window, notes, reminders and calendar access (Python, GTK 4)
      |
Evolution Data Server  Ubuntu's calendar service, with your online accounts
```

| Path | What it is |
| --- | --- |
| `src/` | The app and its fonts |
| `data/` | Menu entry, icon, app description, manual page and AppArmor profile |
| `tests/` | Note-reading tests, and a check that the installed app opens |
| `docs/` | Guides |
| `.github/` | Automatic checks and issue forms |

## Make a release

1. Set the new version in `build-deb.sh`, `src/tnourji-calendar`, `data/ma.tnourji.Calendar.metainfo.xml` and `CHANGELOG.md`.
2. Push to `main` and wait for **Check** to pass.
3. On GitHub, publish a release with the tag `vVERSION`, such as `v1.1.1`. The installer is built and attached automatically in a few minutes.
