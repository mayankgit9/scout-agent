# Scout Agent

An AI web-browsing agent: a Gemini-driven Playwright browser that you can watch and take over from a phone-friendly web UI.

## How it works

- `server.js` launches a persistent Chromium context (Playwright) and exposes a small password-protected HTTP API (`/screen`, `/task`, `/act`).
- Give it a task; Gemini reads a numbered snapshot of the page and replies with one JSON action (`goto` / `click` / `type` / `hold` / `scroll` / `back` / `done`), for up to 15 steps.
- `index.html` streams a live JPEG screenshot and lets you tap, type, scroll, or take manual control at any time (e.g. for logins and CAPTCHAs).

## Security

- Requests require the app password, sent via the `x-password` header; wrong passwords get a 2s delay plus a 401.
- Private / local network hosts are blocked from browsing, and media requests are aborted.
- Page content is treated as untrusted data: the agent never enters passwords or makes purchases, and hands over to you for logins and CAPTCHAs.

## Run

### Environment variables

| Variable | Required | Description |
| --- | --- | --- |
| `APP_PASSWORD` | yes | Access password, 10+ characters |
| `GEMINI_API_KEY` | yes | Google Gemini API key |
| `PORT` | no | HTTP port (default `10000`) |

### Docker

```bash
docker build -t scout-agent .
docker run -p 10000:10000 \
  -e APP_PASSWORD=your-long-password \
  -e GEMINI_API_KEY=your-key \
  scout-agent
```

Then open `http://localhost:10000` and enter the app password when prompted.

### Deploy

The default `PORT=10000` makes this ready for platforms like Render: create a Web Service from this repo, set the environment variables, and deploy. The image is based on the official Playwright image, so browser dependencies are preinstalled.
