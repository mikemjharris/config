---
allowed-tools: Bash(mj-notes list*), Bash(mj-notes reminders*), Bash(mj-notes path), Bash(mj-notes timer *), Bash(mj-notes remind *), Bash(mj-notes unremind *), Read
argument-hint: "[reminders | <number or name>]"
description: List saved notes (in ~/notes) with their next reminder, or open one; notes can carry dated reminders sent on Telegram
---

## Notes

Saved notes are Markdown files in one folder (`mj-notes path`, normally `~/notes`), kept out of git because
they're personal. Any note can carry dated reminders, which arrive on Telegram when due.

User input: `$ARGUMENTS`

If `command -v mj-notes` finds nothing, tell the user to run `~/working/config/ai/setup.sh`.

### List (no input)

```bash
mj-notes list
```

Show the list as printed, then one line: "Open one with `/mj-notes <number>`." If any note has a reminder
to come, also run `mj-notes timer status` and say so if it's off (`mj-notes timer on` turns it on).

### Reminders (`reminders`)

```bash
mj-notes reminders          # add --all to include ones already sent
```

Show them as printed.

### Open one (a number from the list, or part of a title or file name)

Read the file from the notes folder and give a short summary: what it's about, where things stand, what's
next and any reminders to come. Don't paste the whole note unless asked.

### Saving or updating a note (when asked to "save a note", "update the notes" or "remind me")

- One file per topic, named in kebab-case (`boiler-service.md`), in the notes folder. Update an existing
  note on the same topic rather than starting another; check `mj-notes list` first.
- Start the file with this header, and set `updated` to today whenever you change it:

  ```
  ---
  title: Boiler service
  updated: 2026-12-20
  reminders:
    - 2027-01-04: Ring the plumber to book the boiler service.
    - 2027-01-08 18:00: Plumber tomorrow at 10:00; clear the cupboard.
  ---
  ```

- A reminder is `- YYYY-MM-DD: text` or `- YYYY-MM-DD HH:MM: text` (09:00 if no time). The text is the whole
  Telegram message, so make it stand alone: what to do, and the key detail (time, place, who). Each is sent
  once; changing its date or text makes it a new reminder. None go out between 22:00 and 08:00.
- To add or remove a single reminder, `mj-notes remind FILE WHEN TEXT [--title T]` and
  `mj-notes unremind ID` (ids from `mj-notes list --json`) do it without hand-editing the header; scripts that
  manage reminders (e.g. a web page synced from the box) use these.
- Remove reminders that no longer apply. Leave sent ones or delete them; either is fine.
- After saving, run `mj-notes reminders` and tell the user what will be sent and when.
