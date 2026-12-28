# Support

## Getting Started

- **No account?** Register via [open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=skill_cli](https://open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=skill_cli) — sign up with Google or email and activate via Stripe or PayPal on Quick Start for **500 credits / 7 days** (`2.5×` default `200`, CLI & MCP shared). Existing international accounts can enter **`DANNYVIP`** on Purchase Points (`+5,000/mo` `+20%` on `$29.9/mo` or `+10%` on 1-year packs `$29.9+`; excludes `$9.9` first-order special). Mainland-China users: [open.sorftime.com](https://open.sorftime.com) (phone/WeChat, CNY) is more convenient
- **Install**: `npm install -g sorftime-cli`
- **API key**: Get your Account-SK from the dashboard of the site you registered on (open-intl.sorftime.com or open.sorftime.com) → configure with `sorftime add <profile-name> <api-key>`
- **Self-check**: `bash scripts/doctor.sh --connect` verifies install, profile, and live connectivity in one command

## Documentation

- **[README.md](README.md)** — Quick start, helper scripts, field pitfalls, batch operations
- **[SKILL.md](SKILL.md)** — Full skill reference: endpoint catalog, shortcut map, parameter traps, recipes
- **[Wiki](https://github.com/DannylydST/sorftime-data-cli/wiki)** — Quickstart, scripts, trigger evaluation set

## FAQ

**Q: `sorftime: command not found`?**
Run `npm install -g sorftime-cli`. Requires Node.js 16+.

**Q: `sorftime api` returns an error code like `10`?**
Error codes are documented in `resources/_common.md` §6. Quick lookup: `bash scripts/decode.sh 10`.

**Q: A field I expected (e.g. `price`, `monthly sales`) is missing from the response?**
Check `resources/_field_aliases.md` first — Sorftime field names are non-standard (`SalesPrice`, `ListingSalesVolumeOfMonth`, `Ratings`). Don't conclude the endpoint doesn't return the data.

**Q: Batch requests fail with rate-limit errors (code 500/501/694)?**
Use `bash scripts/batch.sh` — it defaults to 1s between requests and supports retries (`--retries`) and resume (`--resume`).

**Q: Can I use this without an AI agent?**
Yes — the CLI and all helper scripts work standalone in any terminal.
