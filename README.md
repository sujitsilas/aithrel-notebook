# Aithrel Notebook

Write a daily note on the left. See your calendar, tasks and key takeaways on the right.

**[Download the Mac beta · 0.1.3-beta.1](https://github.com/sujitsilas/aithrel-notebook/releases/tag/v0.1.3-beta.1)** · Apple Silicon · macOS 14 or later

![Aithrel in Midnight mode. A lake survey uses three colored tags for an idea, meeting notes and a checklist. The sidebar shows the calendar and separate takeaways.](notebook.png)

Switch between Midnight, Kodaikanal and Idaiyangudi in **Settings → Appearance**.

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

## Try a lake survey in one minute

Paste this into a blank day with **⌘⇧V**. It works offline and saves automatically.

```text
Lake survey · Morning count

We counted 18 birds by the reeds and 6 near the pier.

[idea] '''
Compare both spots again at sunset.
'''

[meeting notes] '''
We agreed to repeat the count on Monday.
Maya will bring the binoculars.
'''

[todo] '''
☑ Mark both spots on the map
☐ Pack the field guide
☐ Set a reminder for Monday
'''
```

- Select the title and press **⌘B**. Highlight “18 birds” with **⌘H**.
- Click the arrow beside **[meeting notes]** to fold the transcript. Look for the decision and Maya’s next step under **Key takeaways**.
- Check **Pack the field guide**. The count at the bottom changes to **2 of 3 done**. Type a dash on a new checklist line to add another task.

To start your own block, open **Tags** and choose **Insert block**. Write between the two sets of `'''`. The colored bar marks what belongs to each tag.

## Follow up with research tags

Paste this on another day. Paper lookup needs internet access. If OpenRouter is connected, saving a complete `[signature]` block automatically sends it and any linked cached abstracts to the selected provider and may use credits.

```text
Lake survey · Follow-up

[question] '''
Why do birds gather near reeds?
'''

[paper] '''
https://pubmed.ncbi.nlm.nih.gov/30059562/
'''

[signature] '''
Great blue heron
'''
```

| Tag | What to look for |
| --- | --- |
| `[question]` | Choose an available model in the toolbar, then click **Ask** in the sidebar. |
| `[paper]` | Find the key result under **Main evidence** and click **Read abstract** to check it against the [warbler study](https://pubmed.ncbi.nlm.nih.gov/30059562/). |
| `[signature]` | Connect OpenRouter to get a profile. Click **View all 12 dimensions** to explore traits like structure and behavior. |

![Aithrel showing a question about reeds, a PubMed link and a great blue heron signature alongside an answer, a trait profile and a paper overview.](research-tags.png)

*The screenshot uses prepared sample results, including a [great blue heron](https://www.allaboutbirds.org/guide/great_blue_heron/id) profile. Model responses will vary.*

## Find the original observation

Press **⌘F** and type **reeds**. The matching words appear in context across days. Choose the line with “18 birds” and press **Return** to jump back to the count.

![A search for reeds highlights four matching passages with their dates and line numbers.](search.png)

<details>
<summary><strong>Try an optional local GIF face swap</strong></summary>

Drop a GIF into a note and choose **Copy GIF** to share it. **Copy as Video for WhatsApp** requires FFmpeg at `/opt/homebrew/bin/ffmpeg`.

For face swaps, install Homebrew FFmpeg and set up FaceFusion with its models in `~/Library/Application Support/Aithrel/Tools/FaceFusion`. Use media you have permission to edit and only consenting adults. Both faces below are fictional.

1. Open **Settings → Intelligence** and turn on **Enable [gif] face swaps**.
2. Choose **Tags → gif → Insert block**. Drop a short GIF or photo inside the block first, then add a face portrait.
3. Click the wand. The result appears in the note as a GIF or PNG.

![The Idaiyangudi theme shows the original reaction GIF and portrait above the local face swap result.](gif.png)

</details>

## Choose a model

Open **Settings → Intelligence**. The model menu groups 18 cloud models by estimated reasoning capability, from **Fast** through **Balanced**, **Advanced**, **Deep Reasoning** and **Frontier**. These are suggested tiers, not benchmark results. Within each tier the lower estimated costs come first, assuming five input tokens per output token. Prices show USD per million input and output tokens and refresh on connection.

Without internet, you can still write, search, browse tags and use saved readings. Aithrel uses the available Apple model or local highlights. The previous online selection returns when connectivity comes back.

On macOS 26 or later, **Transcription** defaults to Apple on this Mac. With everyone's permission, press **Fn** to start meeting notes and again to stop. Choosing **Microsoft MAI-Transcribe 2.5** for a connected session sends microphone clips to OpenRouter and its provider and uses credits. If the connection drops, cloud transcription stops and pending audio is lost. Completed text stays in your note.

<details>
<summary>Privacy, updates and feedback</summary>

Use sample notes for this beta. Notes are stored locally in an unencrypted database in `~/Library/Application Support/Aithrel/personal`. Quit the app and back up that folder before updating. To update, keep a copy of the old app and install the new download in its place. Removing the app leaves the notes in place.

The first lake survey exercise works offline. Paper lookups contact external services. Connecting OpenRouter can automatically send saved signature blocks and linked cached abstracts to external providers and use paid credits. Calendar access is optional. Widen the sidebar to see the agenda and open tasks.

[Report a problem](https://github.com/sujitsilas/aithrel-notebook/issues/new) with your macOS version and steps to reproduce it. Issues are public. Leave out private notes, calendar details and credentials.

</details>
