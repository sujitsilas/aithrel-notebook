# Aithrel Notebook

Write a daily note on the left. See your calendar, tasks and key takeaways on the right.

**[Download the Mac beta](https://github.com/sujitsilas/aithrel-notebook/releases/tag/v0.1.3-beta.1)** · Apple Silicon · macOS 14 or later

![Aithrel in Midnight mode. A lake survey uses three colored tags for an idea, meeting notes and a checklist. The sidebar shows the calendar and separate takeaways.](notebook.png)

## Get started

Download **Aithrel-Notebook-0.1.3-arm64.zip** under **Assets**. Unzip it, drag **Aithrel Notebook** to Applications and open it. This beta is ad hoc signed and not Apple-notarized. If macOS blocks it, keep your security settings enabled and [report the message](https://github.com/sujitsilas/aithrel-notebook/issues/new).

<details>
<summary>Prefer Terminal?</summary>

Run these commands in a new directory. No GitHub account is required.

```sh
git clone https://github.com/sujitsilas/aithrel-notebook.git
cd aithrel-notebook
./install.sh && open "$HOME/Applications/Aithrel Notebook.app"
```

The installer verifies the download and stops if the app already exists.

</details>

## Find and share

Press **⌘F** to search across days. Choose a match to jump to the passage. Insert a block from **Tags** and keep the content between the triple quotes. The colored bar shows its boundaries. Click the arrow on a long meeting to fold or expand it.

Drop a GIF into the note and choose **Copy GIF** to share it. **Copy as Video for WhatsApp** also appears if FFmpeg is installed at `/opt/homebrew/bin/ffmpeg`. Optional local face swaps require a separate FaceFusion installation and model downloads. Use only materials you have permission to edit and consenting adults.

## Choose a model

Open **Settings → Intelligence**. The model menu groups 18 cloud models by estimated reasoning capability, from **Fast** through **Balanced**, **Advanced**, **Deep Reasoning** and **Frontier**. These are suggested tiers, not benchmark results. Within each tier the lower estimated costs come first, assuming five input tokens per output token. Prices show USD per million input and output tokens and refresh on connection.

Without internet, you can still write, search, browse tags and use saved readings. Aithrel uses the available Apple model or local highlights. The previous online selection returns when connectivity comes back.

On macOS 26 or later, **Transcription** defaults to Apple on this Mac. With everyone's permission, press **Fn** to start meeting notes and again to stop. Choosing **Microsoft MAI-Transcribe 2.5** for a connected session sends microphone clips to OpenRouter and its provider and uses credits. If the connection drops, cloud transcription stops and pending audio is lost. Completed text stays in your note.

## Try a note in one minute

Paste this into a blank day with **⌘⇧V**. Click a checkbox, then look for the matching sections under **Key takeaways**. Your note saves automatically.

```text
Lake survey · Morning walk

We counted 18 birds by the reeds and 6 near the pier.

[idea]
Compare the same two spots at sunset.

[meeting notes]
We agreed to repeat the count on Friday.
Maya will bring the binoculars.

[todo]'''
☑ Mark both spots on the map
☐ Pack the field guide
☐ Set a reminder for Friday
'''
```

Start a line with a tag or click the **tag icon** to insert one. Inside a checklist, type a dash on a new line to add a box.

**Find** the word “reeds” with ⌘K. **Highlight** “18 birds” with ⌘H. **Drop a photo** into the note and click it to resize.

**Transcribe a meeting** on macOS 26 or later with everyone’s agreement. Tap **Fn** to start a new meeting block and again to stop. Only the transcript is saved.

## Try the research tags

Paste any block below on a new line. The paper needs internet access. If OpenRouter is connected, saving a signature automatically sends that block for processing and may use credits. An unfinished triple-quoted signature waits for its closing quotes.

```text
[question]
Why do birds gather near reeds?

[paper]
https://pubmed.ncbi.nlm.nih.gov/30059562/

[signature]
Great blue heron
```

| Tag | What to look for |
| --- | --- |
| `[question]` | Choose an available model in the toolbar, then click **Ask** in the sidebar. |
| `[paper]` | Find the key result under **Main evidence** and click **Read abstract** to check it against the [warbler study](https://pubmed.ncbi.nlm.nih.gov/30059562/). |
| `[signature]` | Connect OpenRouter to get a profile. Click **View all 12 dimensions** to explore traits like structure and behavior. |

![Aithrel showing a question about reeds, a PubMed link and a great blue heron signature alongside an answer, a trait profile and a paper overview.](research-tags.png)

*The screenshot uses prepared sample results, including a [great blue heron](https://www.allaboutbirds.org/guide/great_blue_heron/id) profile. Model responses will vary.*

<details>
<summary>Privacy, updates and feedback</summary>

Use sample notes for this beta. Notes are stored locally in an unencrypted database in `~/Library/Application Support/Aithrel/personal`. Quit the app and back up that folder before updating. To update, keep a copy of the old app and install the new download in its place. Removing the app leaves the notes in place.

The first lake survey exercise works offline. Paper lookups contact external services. Connecting OpenRouter can automatically send saved signature blocks and linked cached abstracts to external providers and use paid credits. Calendar access is optional. Widen the sidebar to see the agenda and open tasks.

[Report a problem](https://github.com/sujitsilas/aithrel-notebook/issues/new) with your macOS version and steps to reproduce it. Issues are public. Leave out private notes, calendar details and credentials.

</details>
