# Fixing problems

## The app does not open

1. Check your version with `dpkg -s tnourji-calendar | grep Version`. On Ubuntu 24.04 you need 1.1.1 or newer.
2. Run `tnourji-calendar` in a terminal.
3. If it still fails, [open an issue](https://github.com/tnourjiabdellah/tnourji-calendar/issues/new/choose) with the text it shows.

## My notes are not on my phone

Under **My notes**, look at **Save new notes in**. If it says "this PC only", add your account in **Settings > Online Accounts**, then choose it from that list. On the phone, use the same account in its calendar app.

## A calendar is missing

Open Ubuntu's Calendar app. If the calendar is missing there too, add it there. Then press **Refresh** in Tnourji Calendar.

## No daily reminder

1. Press **Show now**. If nothing appears, check **Settings > Notifications** and turn off Do Not Disturb.
2. See when the next ones are due: `systemctl --user list-timers 'tnourji-calendar-*'`

## Remove the app completely

Switch both daily reminders off in the app first, then run:

```sh
sudo apt purge tnourji-calendar
rm -r ~/.local/share/tnourji-calendar
```

Your calendar events stay where they are.
