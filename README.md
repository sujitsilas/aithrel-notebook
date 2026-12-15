# Aithrel Notebook · Private Mac beta

Write daily notes, search past entries, drop screenshots inline and turn meetings into searchable text. This repository distributes test builds to invited GitHub accounts. Please keep the app and download links private.

## Install on an Apple Silicon Mac

Accept your GitHub invitation, then sign in with that account. The app targets macOS 14 or later. Some features, including live transcription, require macOS 26 or later. No Xcode, Python installation or paid model account is needed.

### Terminal

With the [GitHub CLI](https://cli.github.com/) installed, run `gh auth login` once if needed. From a directory where you can create a new folder, run

```sh
gh repo clone sujitsilas/aithrel-notebook
cd aithrel-notebook
./install.sh && open "$HOME/Applications/Aithrel Notebook.app"
```

The installer checks the ZIP checksum and app signature, then installs in your account. It stops if the app already exists. To install a ZIP you already downloaded, pass its path to `./install.sh`.

### Finder

Open the [private beta release](https://github.com/sujitsilas/aithrel-notebook/releases/tag/v0.1.1-beta.1) and download **Aithrel-Notebook-0.1.1-arm64.zip** under Assets. Double-click the ZIP and drag **Aithrel Notebook.app** into your home folder’s Applications folder. The automatic source archives only contain this guide and installer.

This prerelease is ad hoc signed and has no Apple notarization. macOS may block opening it. The signature verifies bundle integrity and does not certify the publisher. If blocked, keep your security settings enabled and report the message to the owner.

## First five minutes

1. Write a short synthetic note. Quit and reopen the app to check that it persists.
2. Select a line and try ⌘H, ⌘B and ⌘I. Use ⌘⇧V to paste text in the notebook font.
3. Drop an image into the note, click to resize it, and search for a nearby word with ⌘K.
4. Expand the right sidebar to see the agenda and open tasks. Calendar access is optional. The app reads calendars synced to your Mac.
5. With everyone’s agreement, tap Fn to start a meeting transcript and tap again to stop. You can also use **Notebook → Start or Stop Meeting Notes**. The app stores the transcript locally and keeps no audio recording.

## Privacy and updates

Use synthetic notes for this beta. The notebook is stored locally in `~/Library/Application Support/Aithrel/personal` in an unencrypted SQLite database. The app reuses that folder if you have an existing installation. Keep a separate backup with the app closed. No tester data needs to be uploaded to this repository.

Leave OpenRouter disconnected for local testing. Connecting can send saved signature blocks and associated cached abstracts to external providers automatically and use paid credits. Paper lookups also contact external services. Developer-only MCP setup requires a separate source environment.

To update, quit the app, back up the data folder, and keep a copy of the old app outside the installation path. Follow the new release instructions. Removing the app leaves the data folder in place.

## Feedback

[Open an issue](https://github.com/sujitsilas/aithrel-notebook/issues/new) with your macOS version, app version, reproduction steps and expected versus observed behavior. Other invited testers can see issues. Omit real notes, calendar details, recordings, credentials and identifiable screenshots.
