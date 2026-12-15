# Aithrel Notebook

Write a daily note on the left. See your calendar, tasks and key takeaways on the right.

**[Download the private Mac beta](https://github.com/sujitsilas/aithrel-notebook/releases/tag/v0.1.1-beta.1)** · Apple Silicon · macOS 14 or later

![Aithrel in Midnight mode. A lake survey uses three colored tags for an idea, meeting notes and a checklist. The sidebar shows the calendar and separate takeaways.](notebook.png)

## Get started

Download **Aithrel-Notebook-0.1.1-arm64.zip** under **Assets**. Unzip it, drag **Aithrel Notebook** to Applications and open it. This beta is ad hoc signed and not Apple-notarized. If macOS blocks it, keep your security settings enabled and [report the message](https://github.com/sujitsilas/aithrel-notebook/issues/new).

<details>
<summary>Prefer Terminal?</summary>

Accept the invitation and sign in with the [GitHub CLI](https://cli.github.com/) using `gh auth login`. Then run

```sh
gh repo clone sujitsilas/aithrel-notebook
cd aithrel-notebook
./install.sh && open "$HOME/Applications/Aithrel Notebook.app"
```

The installer verifies the download and stops if the app already exists.

</details>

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

Paste any block below on a new line. The paper needs internet access. If OpenRouter is connected, saving a signature automatically sends that block for processing and may use credits.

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

Use sample notes for this private beta. Notes are stored locally in an unencrypted database in `~/Library/Application Support/Aithrel/personal`. Quit the app and back up that folder before updating. Removing the app leaves the notes in place.

The first lake survey exercise works offline. Paper lookups contact external services. Connecting OpenRouter can automatically send saved signature blocks and linked cached abstracts to external providers and use paid credits. Calendar access is optional. Widen the sidebar to see the agenda and open tasks.

[Report a problem](https://github.com/sujitsilas/aithrel-notebook/issues/new) with your macOS version and steps to reproduce it. Other testers can see issues. Leave out private notes, calendar details and credentials.

</details>
