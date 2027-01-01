# BOOX Shortcuts

Two launcher icons, **Library** and **Notes**, that open the BOOX built-in Library and Notes screens.
They exist so third-party launchers (e.g. [Readblio](https://github.com/hissinger/readblio)) can pin them:
the launchers' own BOOX entries open these screens with a plain launch intent, which doesn't work.

Each icon fires the right intent at the BOOX launcher (`com.onyx`) and closes at once (no UI, not in recents).

The icons ship as **two apps, one icon each** (`boox.shortcuts` = Library, `boox.shortcuts.notes` = Notes).
Some launchers (InkOS) store custom names and launch by package name, so two icons in one package get the same
name and both open the first screen.

| Icon | Intent | Why |
|---|---|---|
| Library | action `com.onyx.action.LIBRARY` | `LibraryActivity` finishes itself ("target fragment forgot config") unless started with this action |
| Notes | action `com.onyx.intent.action.MAIN_ACTIVITY`, extra `json` = `{"action":"OPEN_NOTE"}` | `NoteActivity` isn't exported; the BOOX home switches to its Notes tab from this (`TabIntentHelper`) |

Other tabs work the same way via the `json` extra (`OPEN_STORAGE`, `OPEN_SHOP`, `OPEN_SETTING`, ...).
If BOOX can't be reached (not a BOOX, or firmware changed the entry point) a toast says so.

## Install

Download `boox-library.apk` and/or `boox-notes.apk` from the latest release (or `dist/`) and:

```
adb install -r boox-library.apk
adb install -r boox-notes.apk
```

Then add "Library" and "Notes" from your launcher's app list.

## Tested (2027-01-01)

| Device | BOOX firmware | Library | Notes |
|---|---|---|---|
| Note Mini C | 4.3.1 | ✅ | ✅ |
| Tab X (×2) | 4.2 | ✅ | ✅ |
| Go 6 Gen II | 4.2.2 | ✅ | ✅ |
| Go Color 7 Gen II | 4.3.1 | ✅ | ✅ |

## Build

```
./build.sh
```

Plain Android SDK, no Gradle: JDK 17+, build-tools, a platform jar. Writes `dist/boox-library.apk` and `dist/boox-notes.apk`.
Signs with `~/.android/debug.keystore` by default (set `KEYSTORE`/`KS_PASS` for another key).
Updates install over an existing copy only when signed with the same key.
