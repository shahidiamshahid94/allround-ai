# AllRound AI

<p align="center">
  <img src="assets/banner.png" alt="AllRound AI — any language, any question" width="100%">
</p>

[![Live demo](https://img.shields.io/badge/Live%20demo-Open-22d3ee)](https://shahidiamshahid94.github.io/allround-ai/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A free all-rounder AI chat app. Talk in **English, Tanglish, Tamil, Hindi** or 18 more
languages. Explain, translate, write, code and summarize — all in one place.

**Chat:** https://shahidiamshahid94.github.io/allround-ai/

No sign-up. No backend. Bring your own free API key — it stays in your browser.

## Features

- **21 languages + auto-detect** — English, Tanglish, Tamil, Hindi, Telugu, Malayalam,
  Kannada, Bengali, Marathi, Urdu, Arabic, Spanish, French, German, Portuguese, Russian,
  Japanese, Korean, Chinese, Indonesian and Thai. Auto mode mirrors whatever you type.
- **6 task modes** — General chat, Explain, Translate, Write, Code and Summarize.
  Each mode changes the instructions and the example prompts.
- **Reply length** — Short, Normal or Detailed, so answers fit the moment.
- **Two free providers** — Groq (`llama-3.3-70b-versatile` etc.) and Google Gemini
  (`gemini-2.5-flash` etc.). Switch anytime in settings.
- **Your key, your browser** — stored in `localStorage`, sent only to the provider you
  picked. There is no server of ours.
- **Chat history** — saved locally and restored on refresh.
- **Markdown replies** — bold, bullet lists and code blocks render nicely.
- **Friendly errors** — wrong key, rate limit, timeout and network issues explained in
  Tanglish, with a retry button.
- **Mobile friendly** — responsive layout, safe-area padding, enter-to-send.
- **Zero build** — one `index.html`, no frameworks, no dependencies.

## Quick start

1. Get a free API key:
   - **Groq** — <https://console.groq.com/keys> (fast, generous free tier)
   - **Gemini** — <https://aistudio.google.com/apikey>
2. Open the app and click **Free API key add pannu** (or the gear icon).
3. Pick the provider, paste the key, choose your reply length, hit **Save**.
4. Pick a language and a mode, type your question, press `Enter`.

Leave the language on **Auto detect** and the app replies in the language you write in.
Pick **Tanglish** to force casual Tamil-in-English replies, or **தமிழ்** for Tamil script.

## Languages

| Language | Code | Reply script |
| --- | --- | --- |
| Auto detect | `auto` | Same as input |
| English | `english` | Latin |
| Tanglish | `tanglish` | Latin (Tamil words) |
| Tamil | `tamil` | தமிழ் |
| Hindi | `hindi` | Devanagari |
| Telugu | `telugu` | తెలుగు |
| Malayalam | `malayalam` | മലയാളം |
| Kannada | `kannada` | ಕನ್ನಡ |
| Bengali | `bengali` | বাংলা |
| Marathi | `marathi` | Devanagari |
| Urdu | `urdu` | اردو |
| Arabic | `arabic` | العربية |
| Spanish | `spanish` | Latin |
| French | `french` | Latin |
| German | `german` | Latin |
| Portuguese | `portuguese` | Latin |
| Russian | `russian` | Cyrillic |
| Japanese | `japanese` | 日本語 |
| Korean | `korean` | 한국어 |
| Chinese | `chinese` | 简体中文 |
| Indonesian | `indonesian` | Latin |
| Thai | `thai` | ไทย |

## Modes

| Mode | What it does |
| --- | --- |
| General | Normal helpful chat for any question. |
| Explain | Simple step-by-step explanation with an example. |
| Translate | Translates your text into the selected language. |
| Write | Drafts or improves emails, messages, captions and bios. |
| Code | Writes clean code with a short explanation and run notes. |
| Summarize | Bullet-point summary plus a one-line takeaway. |

## Privacy

- The key lives in your browser's `localStorage`. It is never sent anywhere except the
  chosen provider's API endpoint.
- Chat history is stored locally in the same browser. **New chat** clears it.
- Removing the key in settings deletes it from `localStorage`.
- There is no analytics, no tracking and no server of our own.

Because this is a static site, the key is visible to anyone who controls your browser or
your device. Don't use a key that has access to billing you care about, and revoke keys
you no longer need from the provider dashboard.

## Run locally

No build step. Open `index.html` in a browser, or serve the folder:

```bash
python -m http.server 8080
# then open http://localhost:8080
```

## Project structure

```
allround-ai/
├── index.html            # The whole app (HTML + CSS + JS)
├── assets/               # Banner and social preview
├── tools/make-assets.ps1 # Regenerates the images
├── LICENSE               # MIT
└── README.md
```

## How it works

The app sends the conversation plus a dynamically built system prompt to the provider's
chat API:

- **Groq** — `POST https://api.groq.com/openai/v1/chat/completions`
  (OpenAI-compatible messages, `Bearer` auth).
- **Gemini** — `POST https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent`
  (`systemInstruction` + `contents`, key in the query string).

The system prompt combines three settings: reply language, task mode and reply length,
then adds accuracy and formatting rules. That prompt is rebuilt on every request, so
switching language or mode takes effect immediately, even mid-conversation.

## Roadmap

- [ ] Streaming replies
- [ ] Voice input and text-to-speech
- [ ] Multiple saved chats with titles
- [ ] Optional local agent backend with approval-gated tools (files, commands, web)

## License

[MIT](LICENSE) © shahidiamshahid94
