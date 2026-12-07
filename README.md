# Secret Diary

Tell it about your day, and it adds a dated entry to a note called **Secret Diary** in Apple Notes.
Everything stays on your Mac. Nothing is sent anywhere.

## One-line setup
    git clone https://github.com/duke86898/secret-diary.git ~/secret-diary && zsh ~/secret-diary/install.sh

## Use it
- **Type or talk:** open **Secret Diary** from Spotlight (Cmd-Space). Type, or press the
  dictation key (fn twice, or the mic key) and speak. Then click Save.
- **Terminal:** `secret-diary "Today I closed the Miller order..."`

## One-time permission
The first time, macOS asks whether Secret Diary (or Terminal) can control **Notes**. Click **OK**.
If you clicked Don't Allow, turn it back on in System Settings > Privacy & Security > Automation.
