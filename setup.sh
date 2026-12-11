#!/usr/bin/env bash
# Sets up your site's Supabase project, or checks it, using the release of the
# EveryVoice SpeechRecorder named in speech-recorder-version:
#
#   ./setup.sh            set up or update the project, then print a report
#   ./setup.sh --check    only print the report; changes nothing
#
# Run it again after changing speech-recorder-version, to apply that release's
# database changes. It needs the Supabase CLI (logged in with `supabase login`),
# Node, curl, unzip and openssl. See ./setup.sh --help for more options.
set -euo pipefail
cd "$(dirname "$0")"

version="$(tr -d '[:space:]' < speech-recorder-version)"
work=".speech-recorder"
release="${work}/${version}"

# Download the release once per version.
if [[ ! -d "$release" ]]; then
  mkdir -p "$work"
  echo "Downloading EveryVoice SpeechRecorder ${version}..."
  curl -fsSL -o "${work}/release.zip" \
    "https://github.com/EveryVoiceTTS/SpeechRecorder/releases/download/${version}/speech-recorder-${version}.zip"
  unzip -q -o "${work}/release.zip" -d "$work"
  mv "${work}/speech-recorder-${version}" "$release"
  rm "${work}/release.zip"
fi

# Remember the project between versions, so it's only asked for once.
ref_args=()
if [[ -f "${work}/project-ref" ]]; then
  ref_args=(--project-ref "$(cat "${work}/project-ref")")
fi

status=0
(cd "$release" && ./setup-site.sh --config ../../config/community-config.yaml "${ref_args[@]+"${ref_args[@]}"}" "$@") || status=$?

if [[ -f "${release}/supabase/.temp/project-ref" ]]; then
  cp "${release}/supabase/.temp/project-ref" "${work}/project-ref"
fi
exit $status
