# EveryVoice SpeechRecorder starter

Use this template to run an [EveryVoice SpeechRecorder](https://github.com/EveryVoiceTTS/SpeechRecorder)
site for your community on GitHub Pages, with no server to look after.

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
| `.github/workflows/publish.yml` | Checks your settings and publishes the site whenever `main` changes. |

## Setting up your site

1. **Make your copy.** Select **Use this template → Create a new repository**.
   Make it **public**: GitHub Pages is free for public repositories, and
   nothing in this repository is secret.
2. **Set up Supabase**, which holds your site's accounts, prompts and reviews,
   and saves the recordings. Follow
   [Setting up Supabase](https://speech-recorder.everyvoice.ca/supabase-setup)
   and [Storage options](https://speech-recorder.everyvoice.ca/storage), using
   the `supabase/` folder of the
   [release](https://github.com/EveryVoiceTTS/SpeechRecorder/releases) named in
   `speech-recorder-version`.
3. **Fill in `config/community-config.yaml`**: at least your community's name and
   contact email, and your Supabase project's `url` and `publishable_key`. You can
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

If the workflow stops at **Check community-config.yaml**, its log says which
settings to fix.

## Updating

To move to a newer release of the app, change the version in
`speech-recorder-version` (see the
[releases](https://github.com/EveryVoiceTTS/SpeechRecorder/releases)) and commit.
Check the release notes first: a release that changes the database needs its
migrations applied to your Supabase project before the site is published.

## Licence

MIT, like the EveryVoice SpeechRecorder. See [LICENSE](./LICENSE).
