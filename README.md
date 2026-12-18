# Aithrel Notebook

Write daily notes, transcribe meetings, track tasks and explore research papers on your Mac. Notes save locally. Writing and search work offline.

**[Download the Mac beta · 0.1.3-beta.1](https://github.com/sujitsilas/aithrel-notebook/releases/tag/v0.1.3-beta.1)** · Apple Silicon · macOS 14 or later

Unzip the download under **Assets** and drag **Aithrel Notebook** to Applications. This beta is ad hoc signed and hasn’t been notarized by Apple.

<details>
<summary>Install from Terminal</summary>

```sh
git clone https://github.com/sujitsilas/aithrel-notebook.git
cd aithrel-notebook
./install.sh && open "$HOME/Applications/Aithrel Notebook.app"
```

</details>

## Capture a day

Choose **Tags → Insert block**. Use `[idea]` for observations, `[meeting notes]` for decisions and next steps, and `[todo]` for checklists. Each gets its own takeaway.

![Dawn field notes in Kodaikanal with a highlighted bird count, meeting decisions and three tasks.](notebook.png)

<details>
<summary>Copy the field notes and paste with ⌘⇧V</summary>

```text
Lake survey · Dawn field notes

At 6 am we saw 18 birds by the reeds and 6 by the pier.

[idea] '''
Does the pattern change at dusk?
'''

[meeting notes] '''
We agreed to count for ten minutes at each spot.
Maya will lead the sunset count.
'''

[todo] '''
☑ Map both spots
☐ Pack binoculars
☐ Meet Maya at 5 pm
'''
```

</details>

- **Transcribe** with **Fn** on macOS 26 or later. Ask everyone first. Press **Fn** again to stop.
- **Search** with **⌘F**. Select a highlighted match to jump to the passage.
- **Add images** by dragging or pasting them into a note. Click to resize.

<details>
<summary>See search results across days</summary>

![Search highlights “reeds” in four dated passages.](search.png)

</details>

## Explore a research question

| Tag | What you can do |
| --- | --- |
| `[question]` | Choose a model and click **Ask** for an answer. |
| `[paper]` | Paste a DOI or PubMed link to see the study’s findings, methods and limits. Requires internet. |
| `[signature]` | Profile a subject across 12 dimensions with OpenRouter. |

![A question about two bird counts, a warbler study and a great blue heron profile in Kodaikanal.](research-tags.png)

*Illustrative answers based on a [warbler study](https://pubmed.ncbi.nlm.nih.gov/30059562/) and [heron field guide](https://www.allaboutbirds.org/guide/Great_Blue_Heron/id).*

<details>
<summary>Copy the research example</summary>

With OpenRouter connected, saving a signature automatically sends that block and linked cached abstracts to the selected provider. Charges may apply.

```text
Lake survey · Checking the count

[question] '''
We saw 18 birds by the reeds and 6 by the pier.
How should we compare the two sites?
'''

[paper] '''
https://pubmed.ncbi.nlm.nih.gov/30059562/
'''

[signature] '''
Great blue heron
'''
```

</details>

<details>
<summary>Make and share GIFs</summary>

Drop a GIF into a note and choose **Copy GIF**. **Copy as Video for WhatsApp** requires Homebrew FFmpeg.

For local face swaps, install FFmpeg and set up FaceFusion in `~/Library/Application Support/Aithrel/Tools/FaceFusion`. Enable `[gif]` in **Settings → Intelligence**. Add a GIF or photo, then a portrait, and click the wand. Use permitted media and consenting adults.

![A GIF, a fictional portrait and the face swap result in Kodaikanal.](gif.png)

</details>

<details>
<summary>Privacy, models and backups</summary>

- Use sample notes during the beta. Quit the app and back up `~/Library/Application Support/Aithrel/personal` before updating. The database is unencrypted.
- Choose models and compare prices in **Settings → Intelligence**. Cloud requests can use paid credits. Paper lookups contact external services.
- Apple transcription runs locally by default. Cloud transcription sends audio clips to OpenRouter and its provider. Unprocessed audio is lost if disconnected.

</details>

[Report a bug](https://github.com/sujitsilas/aithrel-notebook/issues/new) · Issues are public. Leave out private information.
