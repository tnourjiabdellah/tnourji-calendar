# Using the app

## Write a note

Type a note and press **Enter**. Check the result, then press **Enter** again to add it. **Shift+Enter** starts a new line.

| You write | It understands |
| --- | --- |
| `Friday 2-3 pm lab review with Sara` | Next Friday, 14:00 to 15:00 |
| `Tomorrow 10h30 réunion avec Karim à Benguerir` | Tomorrow, 10:30 to 11:30, in Benguerir |
| `15 January at 9 am shift meeting in Building 40 for 2 hours` | 15 January, 09:00 to 11:00, Building 40 |
| `next tursay at 2 pm meeting` | Thursday, and offers the other possible dates |

- `5/1` means 5 January (day, then month).
- With no end time, a meeting lasts one hour.
- With a time but no day, it means the next time that hour comes round.
- Each event gets a reminder 30 minutes before.

Very long text, such as a whole pasted Zoom invitation, may be read wrongly. Repeating meetings are shown but can't be created here.

## Change or remove a meeting

Under **My notes**, use **Change** or **Remove**. Both also update your calendar. Change meetings made elsewhere in the calendar they came from.

## Daily reminders

Both are on from the first time you open the app: 07:00 for today and 21:00 for tomorrow. Change the times, switch them off or try them with **Show now** under **Daily reminders**.

The app can be closed, but the computer must be on and you must be signed in. If it was asleep, the reminder comes when it wakes, unless it is too late to be useful.

## Labels

The **CERN** and **UM6P** buttons add that name in front of the title and colour the note. Calendars with either name in their title get the same colour. To use your own labels, change them in `src/index.html` and [build the app](development.md).

## Your data

Notes and settings are in `~/.local/share/tnourji-calendar/`. Events are in the calendar you chose. The app has no server, tracking or AI service.
