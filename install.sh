#!/bin/zsh
# Installs the secret-diary command and a "Secret Diary" app you can open from Spotlight.
set -e
here="${0:A:h}"
mkdir -p "$HOME/.local/bin" "$HOME/Applications"
cp "$here/secret-diary" "$HOME/.local/bin/secret-diary"
chmod +x "$HOME/.local/bin/secret-diary"
grep -q '.local/bin' "$HOME/.zshrc" 2>/dev/null || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc"

osacompile -o "$HOME/Applications/Secret Diary.app" \
  -e 'set t to text returned of (display dialog "How was your day?" default answer "" with title "Secret Diary" buttons {"Cancel", "Save"} default button "Save")' \
  -e 'do shell script quoted form of (POSIX path of (path to home folder) & ".local/bin/secret-diary") & " " & quoted form of t' \
  -e 'display notification "Saved to your Secret Diary." with title "Secret Diary"'

echo "Installed. Open \"Secret Diary\" from Spotlight, or run: secret-diary \"Today I...\""
