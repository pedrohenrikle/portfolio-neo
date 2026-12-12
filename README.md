# Pedro Klein — Personal Portfolio

Retro green terminal-themed personal portfolio built with **Elm** and standalone **HTML/CSS/JS**, ready to host on **GitHub Pages**.

## Features

- **Bilingual (EN / PT)** — defaults to English with an instant `EN / PT` language switcher in the header
- **Interactive terminal UI** — typewriter boot sequence (`whoami`, `/etc/pedro-release`, `~/skills/`, `career.service`, `~/.contact`) and shell-style section navigation (`about.sh`, `experience.sh`, `skills.sh`, `contact.sh`)
- **Zero-build deploy** — standalone `index.html` works out of the box with no dependencies
- **Dynamic footer year** — automatically reflects the current year
- **Responsive layout** — adapts cleanly to desktop and mobile screens

## Structure

```text
/
├── index.html       # Standalone version (no build required)
├── Main.elm         # Elm source code (EN / PT)
└── src/
    └── elm.json     # Elm project configuration
```

## Deploy (GitHub Pages)

`index.html` is ready to serve with zero dependencies:

1. Push the repository to GitHub
2. Go to **Settings → Pages**
3. Under *Source*, select `Deploy from a branch` → `main` → `/ (root)`

## Local Preview

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000`.

## Building from Elm (Optional)

Requires [Node.js](https://nodejs.org/) and the Elm compiler (`npm install -g elm`):

```bash
elm make Main.elm --output=elm.js --optimize
```

## Tech

- [Elm 0.19.1](https://elm-lang.org/)
- Vanilla HTML, CSS & JavaScript
- JetBrains Mono (Google Fonts)
- Retro green terminal theme 🟩
