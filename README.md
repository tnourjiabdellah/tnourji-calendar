<div align="center">

<img src="data/ma.tnourji.Calendar.svg" width="96" alt="">

# Tnourji Calendar

**Write a meeting the way you would say it, and it goes to your calendar.**

[![Check](https://github.com/tnourjiabdellah/tnourji-calendar/actions/workflows/check.yml/badge.svg)](https://github.com/tnourjiabdellah/tnourji-calendar/actions/workflows/check.yml)
[![Release](https://img.shields.io/github/v/release/tnourjiabdellah/tnourji-calendar)](https://github.com/tnourjiabdellah/tnourji-calendar/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-4b1226)](LICENSE)

[Install](#install) · [How to use it](docs/usage.md) · [Fix a problem](docs/troubleshooting.md) · [Changes](CHANGELOG.md)

<img src="docs/screenshot.png" width="820" alt="The app with a yellow note, the next meeting and a Join button, and a 14-day strip">

</div>

A free desktop app for Ubuntu, by **Abdellah Tnourji**.

- **Plain English or French.** Write `Friday 2-3 pm lab review with Sara`. Misspelled days are fine.
- **You check first.** Nothing is saved until you have seen the date, time and place.
- **Everything in one place.** Your next meeting with a Join button, and all your calendars for the next 14 days.
- **Daily reminders.** Today's plan every morning, tomorrow's every evening.
- **Private.** No server, no tracking and no AI service.

## Install

You need Ubuntu 24.04 or newer with its standard desktop.

**1. Download** the `.deb` file from the [latest release](https://github.com/tnourjiabdellah/tnourji-calendar/releases/latest).

**2. Install it.** Open a terminal in the folder where you saved it and run:

```sh
sudo apt install ./tnourji-calendar*.deb
```

**3. Connect your calendar.** Open **Settings > Online Accounts**, add your Google account and keep **Calendar** switched on.

**4. Open Tnourji Calendar** from your apps. Under **My notes**, check that **Save new notes in** shows your account.

**5. Write your first note**, such as `tomorrow at 4 pm test`. Press **Enter**, check it, and press **Enter** again.

For an Outlook calendar, add its ICS link in Ubuntu's Calendar app. It then shows here too, as read-only.

## Learn more

| I want to | Go to |
| --- | --- |
| See what I can write, and set reminders | [Using the app](docs/usage.md) |
| Fix something that doesn't work | [Fixing problems](docs/troubleshooting.md) |
| Report a problem or suggest an idea | [Issues](https://github.com/tnourjiabdellah/tnourji-calendar/issues/new/choose) |
| Change or build the code | [Working on the code](docs/development.md) |

## License

[MIT](LICENSE) © 2026 Abdellah Tnourji. The Newsreader and Instrument Sans fonts are under the SIL Open Font License (see `src/fonts`).

This is a personal project, not affiliated with CERN, UM6P, Google or Microsoft.
