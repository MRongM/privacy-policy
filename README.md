# Privacy policies, disclaimers and terms

Static privacy policies and related legal documents published by MRongM at [privacy-policy.328064.xyz](https://privacy-policy.328064.xyz/).

## Pre-submission check

Before **each** Play review request, including resubmissions and store-only edits, verify both the privacy policy and the disclaimer against the candidate, in-app disclosures, Play listing and Data safety. Keep evidence for each in the release's `compliance/legal-documents.md`. From the app root run `python3 GooglePlayCompass/scripts/google-play/validate-legal.py` immediately before submission. Missing, failed or unverified checks block submission. A pass is not authorization.

Compass calls this read-only site check. To diagnose the public pages separately, for example:

```sh
python3 scripts/legal-pages.py --review audioloop --package com.mrongm.audioloop \
  --disclaimer https://privacy-policy.328064.xyz/audioloop/disclaimer/
```

It compares anonymous HTTP 200 HTML responses with local privacy and disclaimer pages in every published language. An existing disclaimer cannot be skipped. Where no standalone page exists, Compass must verify the recorded `inline` location or `not-required` rationale and supporting evidence. The site check alone does not verify the release, translation quality, in-app behavior or Play Console.

## Google Play review videos

Host review demos here on **GitHub Pages**, not YouTube. These videos are public evidence for Play review, not store preview videos. Follow the [repository rules](AGENTS.md) before publishing.

1. Match the app's package and existing policy URL to `docs/<slug>/`. Add only the verified final MP4 as `docs/<slug>/<feature>-<versionCode>.mp4`. Check the picture, audio and metadata for private information. Keep raw captures and logs out of the site.
2. Use a new filename for a new cut. Keep existing URLs live. A video-only change needs no edits to policy pages or the site index. With permission to publish the video, check the exact diff and wait for Pages to deploy the approved commit.
3. Open `https://privacy-policy.328064.xyz/<slug>/<feature>-<versionCode>.mp4` while signed out. Check playback, a complete HTTP 200 download with `Content-Type: video/mp4`, and a SHA-256 match with the local file. Give the verified URL to the app's release owner, not a GitHub file viewer URL.

Example: `docs/offline-voice-notes/foreground-transcription-18.mp4` → [Offline Voice Notes · local transcription](https://privacy-policy.328064.xyz/offline-voice-notes/foreground-transcription-18.mp4).

## Safety notices and terms of use

These are site routes, not deployment receipts. Use the language picker on each page. English is the default. The nine editions are `en`, `zh-Hans`, `zh-Hant`, `es`, `pt-BR`, `fr`, `de`, `ja`, `ko`; TaskChime also has `es-419`. A link marked “English” leads to the English version when the related document has no matching translation.

| Android app | Disclaimer | Terms of use |
| --- | --- | --- |
| Steady First / 先稳一步 | [Family safety](https://privacy-policy.328064.xyz/parentguide/disclaimer/) | — |
| Power Menu / 电源菜单 | [Shutdown and restart](https://privacy-policy.328064.xyz/shutdown/disclaimer/) | — |
| Internal Audio Recorder / 音频内录 | [Recording and consent](https://privacy-policy.328064.xyz/audioloop/disclaimer/) | — |
| CycleLedger | [Local records and exports](https://privacy-policy.328064.xyz/cycleledger/disclaimer/) | [CSV export](https://privacy-policy.328064.xyz/cycleledger/terms/) |
| TaskChime / 念事 | [Reminder reliability](https://privacy-policy.328064.xyz/taskchime/disclaimer/) | [Files and AI connectors](https://privacy-policy.328064.xyz/taskchime/terms/) |

Edit the relevant `legal/<slug>.json` **outside** the published directory. Use plain text, one paragraph per entry, with the key message first. Keep `en` complete, update `updated` and review matching paragraphs across languages. Generate only the app you changed, e.g. `python3 scripts/legal-pages.py --write parentguide`. Review both the JSON and the generated HTML. Run `bash scripts/validate-site.sh` (Python 3.9+ and ripgrep) for a read-only check. Neither command deploys anything.

## Privacy policies and legacy links

| Application | Document | Language | Public URL |
| --- | --- | --- | --- |
| Steady First / 先稳一步 | Privacy Policy | English / 简体中文 / 繁體中文 / Español / Português (Brasil) / Français / Deutsch / 日本語 / 한국어 | [en](https://privacy-policy.328064.xyz/parentguide/) · [zh-Hans](https://privacy-policy.328064.xyz/parentguide/zh-cn.html) · [zh-Hant](https://privacy-policy.328064.xyz/parentguide/zh-tw.html) · [es](https://privacy-policy.328064.xyz/parentguide/es.html) · [pt-BR](https://privacy-policy.328064.xyz/parentguide/pt-br.html) · [fr](https://privacy-policy.328064.xyz/parentguide/fr.html) · [de](https://privacy-policy.328064.xyz/parentguide/de.html) · [ja](https://privacy-policy.328064.xyz/parentguide/ja.html) · [ko](https://privacy-policy.328064.xyz/parentguide/ko.html) |
| PazzleLine | Privacy Policy | English / 简体中文 / Español / Português (Brasil) / Français / Deutsch / 日本語 / 한국어 | [en](https://privacy-policy.328064.xyz/pazzleline/) · [zh-Hans](https://privacy-policy.328064.xyz/pazzleline/zh-cn.html) · [es](https://privacy-policy.328064.xyz/pazzleline/es.html) · [pt-BR](https://privacy-policy.328064.xyz/pazzleline/pt-br.html) · [fr](https://privacy-policy.328064.xyz/pazzleline/fr.html) · [de](https://privacy-policy.328064.xyz/pazzleline/de.html) · [ja](https://privacy-policy.328064.xyz/pazzleline/ja.html) · [ko](https://privacy-policy.328064.xyz/pazzleline/ko.html) |
| Love Rescue / 恋爱营救 | Privacy Policy | English | [https://privacy-policy.328064.xyz/loverescue/](https://privacy-policy.328064.xyz/loverescue/) |
| Critter Merge / 萌兽合合乐 | Privacy Policy | English / 简体中文 | [https://privacy-policy.328064.xyz/critter-merge/](https://privacy-policy.328064.xyz/critter-merge/) |
| Offline Voice Notes | Privacy Policy | English / 简体中文 / 繁體中文 / Español / Français / Deutsch / 日本語 / 한국어 / Português / العربية | [en](https://privacy-policy.328064.xyz/offline-voice-notes/) · [zh-Hans](https://privacy-policy.328064.xyz/offline-voice-notes/zh-cn.html) · [zh-Hant](https://privacy-policy.328064.xyz/offline-voice-notes/zh-tw.html) · [es](https://privacy-policy.328064.xyz/offline-voice-notes/es.html) · [fr](https://privacy-policy.328064.xyz/offline-voice-notes/fr.html) · [de](https://privacy-policy.328064.xyz/offline-voice-notes/de.html) · [ja](https://privacy-policy.328064.xyz/offline-voice-notes/ja.html) · [ko](https://privacy-policy.328064.xyz/offline-voice-notes/ko.html) · [pt / pt-BR](https://privacy-policy.328064.xyz/offline-voice-notes/pt-br.html) · [ar](https://privacy-policy.328064.xyz/offline-voice-notes/ar.html) |
| Toybox Battle | Privacy Policy | English | [https://privacy-policy.328064.xyz/toybox/](https://privacy-policy.328064.xyz/toybox/) |
| CycleLedger | Privacy Policy | English | [https://privacy-policy.328064.xyz/cycleledger/](https://privacy-policy.328064.xyz/cycleledger/) |
| CycleLedger | Privacy Policy | 简体中文 | [https://privacy-policy.328064.xyz/cycleledger/zh-cn.html](https://privacy-policy.328064.xyz/cycleledger/zh-cn.html) |
| TaskChime / 念事 | Privacy Policy | English / 简体中文 / Español (Latinoamérica) | [en](https://privacy-policy.328064.xyz/taskchime/) / [中文](https://privacy-policy.328064.xyz/taskchime/zh-cn.html) / [es-419](https://privacy-policy.328064.xyz/taskchime/es-419.html) |
| Hourly Chime / 整点报时 | Privacy Policy | English | [https://privacy-policy.328064.xyz/timekeeper/](https://privacy-policy.328064.xyz/timekeeper/) |
| Hourly Chime / 整点报时 | Privacy Policy | 简体中文 | [https://privacy-policy.328064.xyz/timekeeper/zh-cn.html](https://privacy-policy.328064.xyz/timekeeper/zh-cn.html) |
| Hobgoblin Android | Privacy Policy | English | [https://privacy-policy.328064.xyz/hobgoblin/](https://privacy-policy.328064.xyz/hobgoblin/) |
| Hobgoblin Android | Privacy Policy | 简体中文 | [https://privacy-policy.328064.xyz/hobgoblin/zh-cn.html](https://privacy-policy.328064.xyz/hobgoblin/zh-cn.html) |
| Hobgoblin Android | Privacy Policy | 日本語 | [https://privacy-policy.328064.xyz/hobgoblin/ja.html](https://privacy-policy.328064.xyz/hobgoblin/ja.html) |
| Hobgoblin Android | Privacy Policy | 한국어 | [https://privacy-policy.328064.xyz/hobgoblin/ko.html](https://privacy-policy.328064.xyz/hobgoblin/ko.html) |
| AudioLoop | Privacy Policy | English | [https://privacy-policy.328064.xyz/audioloop/](https://privacy-policy.328064.xyz/audioloop/) |
| AudioLoop | Privacy Policy | 简体中文 | [https://privacy-policy.328064.xyz/audioloop/zh-cn.html](https://privacy-policy.328064.xyz/audioloop/zh-cn.html) |
| One-tap Shutdown / 一键关机 | Privacy Policy | English | [https://privacy-policy.328064.xyz/shutdown/](https://privacy-policy.328064.xyz/shutdown/) |
| One-tap Shutdown / 一键关机 | Privacy Policy | 简体中文 | [https://privacy-policy.328064.xyz/shutdown/zh-cn.html](https://privacy-policy.328064.xyz/shutdown/zh-cn.html) |
| MergeLong | Terms & Conditions | English | [https://privacy-policy.328064.xyz/mergelong/](https://privacy-policy.328064.xyz/mergelong/) |

The files under `docs/` are published as a dependency-free GitHub Pages site. The original Markdown policy sources remain at the repository root.
