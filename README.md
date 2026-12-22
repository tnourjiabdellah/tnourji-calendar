# Tnourji Calendar

Write a meeting the way you would say it, and it goes to your calendar. A desktop app for Ubuntu, by **Abdellah Tnourji**.

![Tnourji Calendar showing a note, the next meeting and the 14-day view](docs/screenshot.png)

- **Plain-language notes** in English or French, with common spelling mistakes in day names handled
- **Always asks first:** you see the date, time and place it understood before anything is saved
- **Next meeting** with a countdown and a Join button for Zoom, Teams and Google Meet
- **All your calendars** together for the next 14 days
- **Daily reminders:** a notification every morning with today's plan, and every evening with tomorrow's
- **Private:** no server, no tracking and no AI service. Notes are read on your computer and saved through the calendar accounts you set up in Ubuntu

## Install

You need Ubuntu 24.04 or newer with the standard GNOME desktop.

1. Download the `.deb` file from the [latest release](https://github.com/tnourjiabdellah/tnourji-calendar/releases/latest).
2. In the folder where you saved it, run this, with the version you downloaded in place of `VERSION`:

   ```sh
   sudo apt install ./tnourji-calendar_VERSION_all.deb
   ```

3. Open **Tnourji Calendar** from your apps.

To remove it: `sudo apt remove tnourji-calendar`

## Connect your calendar

1. Open **Settings > Online Accounts** and add your Google account.
2. Keep **Calendar** switched on.
3. In the app, under **My notes**, check that **Save new notes in** shows your account.

If it says "this PC only", notes stay on your computer and do not reach your phone.

To see an Outlook or other calendar too, add its ICS link in Ubuntu's Calendar app. It is read-only and shows up here with the others.

## How to use it

Type a note, press **Enter**, check the result, then press **Enter** again to add it. **Shift+Enter** starts a new line.

| You write | It understands |
| --- | --- |
| `Friday 2-3 pm lab review with Sara` | Next Friday, 14:00 to 15:00 |
| `Tomorrow 10h30 réunion avec Karim à Benguerir` | Tomorrow, 10:30 to 11:30, in Benguerir |
| `15 January at 9 am shift meeting in Building 40 for 2 hours` | 15 January, 09:00 to 11:00, Building 40 |
| `next tursay at 2 pm meeting` | Thursday, and offers the other possible dates |

Good to know:

- Dates like `5/1` are read as day/month.
- With no end time, a meeting lasts one hour. With a time but no day, it means the next time that hour comes round.
- Each event gets a reminder 30 minutes before.
- Use **Change** and **Remove** on a note to update or delete its event.
- The **CERN** and **UM6P** buttons add that name in front of the title and colour the note. A calendar with either name in its title gets the same colour. To use your own labels, edit them in `src/index.html`.

## Daily reminders

These are on from the first time you open the app: 07:00 for today, 21:00 for tomorrow. Change the times or switch them off under **Daily reminders**. The app does not need to be open, but the computer must be on and you must be signed in. If it was asleep at that time, the reminder comes when it wakes, unless it is too late to be useful.

Before removing the app, switch both reminders off to clear their timers.

## Run or build from source

```sh
sudo apt install python3-gi gir1.2-gtk-4.0 gir1.2-adw-1 gir1.2-webkit-6.0 \
  gir1.2-javascriptcoregtk-6.0 gir1.2-ecal-2.0 gir1.2-edataserver-1.2 evolution-data-server
git clone https://github.com/tnourjiabdellah/tnourji-calendar.git
cd tnourji-calendar

TNOURJI_SHARE="$PWD/src" /usr/bin/python3 src/tnourji-calendar   # run it
./build-deb.sh                                                   # build dist/*.deb
node --test tests/parser.test.js                                 # test how notes are read
```

| Path | What it is |
| --- | --- |
| `src/index.html` | The interface and the code that reads notes |
| `src/tnourji-calendar` | The app window and the link to Ubuntu's calendar service (Evolution Data Server) |
| `data/` | Menu entry, icon, app description and manual page |

Notes are stored in `~/.local/share/tnourji-calendar/`.

## Known limits

- Very long text, such as a whole pasted Zoom invitation, may be read wrongly. Check it before adding.
- Repeating meetings can be seen but not created here.
- Tested on Ubuntu 24.04.

## License

[MIT](LICENSE) © 2026 Abdellah Tnourji. The bundled Newsreader and Instrument Sans fonts are under the SIL Open Font License (see `src/fonts`).

This is a personal project. It is not affiliated with CERN, UM6P, Google or Microsoft.
