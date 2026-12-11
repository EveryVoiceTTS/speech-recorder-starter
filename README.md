# EveryVoice SpeechRecorder starter

Use this template to run an [EveryVoice SpeechRecorder](https://github.com/EveryVoiceTTS/SpeechRecorder)
site on GitHub Pages.

The EveryVoice SpeechRecorder is a web application for recording text and audio
together, so that language communities can build their own speech datasets.
Coordinators upload prompts, speakers record them in their web browser,
reviewers check each recording, and coordinators export the results. Read more
in the [documentation](https://speech-recorder.everyvoice.ca).

This repository holds only your site's settings. The app itself is downloaded
from the EveryVoice SpeechRecorder's releases each time the site is published.

| File                            | What it's for                                                        |
| ------------------------------- | -------------------------------------------------------------------- |
| `config/community-config.yaml`  | Your community's settings. You fill this in.                         |
| `speech-recorder-version`       | Which release of the app to publish, e.g. `v0.1.0`.                  |
| `setup.sh`                      | Sets up and checks your Supabase project, with that release.         |
| `.github/workflows/publish.yml` | Checks your settings and publishes the site whenever `main` changes. |

## Setting up your site

1. **Make your copy.** Select **Use this template → Create a new repository**.
   Make it **public**: GitHub Pages is free for public repositories, and
   nothing in this repository is secret.
2. **Set up Supabase**, which holds your site's accounts, prompts and reviews,
   and saves the recordings. Create a project at
   [supabase.com](https://supabase.com/dashboard), install the
   [Supabase CLI](https://supabase.com/docs/guides/local-development/cli/getting-started)
   and run `supabase login`. Then, in a copy of your new repository:

   ```bash
   ./setup.sh
   ```

   It asks for your project, sets up its database, functions and storage, creates
   the first coordinator, fills in your Supabase details in
   `config/community-config.yaml`, and ends with a report checking each part.
   Commit the config afterwards. `./setup.sh --check` prints the report again
   at any time. [Setting up Supabase](https://speech-recorder.everyvoice.ca/supabase-setup)
   explains each step, and how to do them by hand.

3. **Fill in `config/community-config.yaml`**: at least your community's name and
   contact email (`./setup.sh` fills in the Supabase `url` and `publishable_key`). You can
   edit it on GitHub: open the file and select the pencil icon. To show prompts in
   your own font, add the font file to `config/fonts/` (see `prompt_font` in the
   file).
4. **Turn on GitHub Pages**: **Settings → Pages → Build and deployment → Source:
   GitHub Actions**. To use your own domain, such as `record.example.org`, add it
   under **Custom domain** on the same page.
5. **Publish.** Committing a change to `main` publishes the site, or run **Publish
   the site** from the **Actions** tab. When it finishes, your site's address is
   shown there and under **Settings → Pages**: your custom domain, or
   `https://<owner>.github.io/<repository>/`.

If the workflow stops at **Check community-config.yaml**, its log will say which
settings to fix.

## Updating

To move to a newer release of the app, change the version in
`speech-recorder-version` (see the
[releases](https://github.com/EveryVoiceTTS/SpeechRecorder/releases)), run
`./setup.sh` to apply its database changes, and commit.

## Licence

MIT, as with the EveryVoice SpeechRecorder. See [LICENSE](./LICENSE).
