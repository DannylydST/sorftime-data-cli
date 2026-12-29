# GitHub Maintenance & Shift-Left Release Checklist

> Public release checklist for maintaining the `sorftime-data-cli` repository.
> Automated enforcement runs in CI via `.github/workflows/shift-left-public-lint.yml` (`python scripts/lint_public_surfaces.py`).

---

## Before Every Release

- [ ] `bash scripts/doctor.sh --connect` passes (env + live API).
- [ ] Run `python scripts/lint_public_surfaces.py` with **0 violations**.
- [ ] If `resources/*.md` changed: run `bash scripts/gen-index.sh` and commit `resources/_endpoints-index.md`.
- [ ] Verify live supported marketplaces before announcing platform coverage.
- [ ] `README.md`: Keep outcome-first seller automation hooks above the fold; place dated `What's New` below (fold older entries in `<details>`).
- [ ] `CHANGELOG.md`: Add `[YYYY-MM-DD]` entry (`Added` / `Fixed` / `Changed`).
- [ ] `Wiki` synced: new pages + `_Sidebar.md` + `Home.md` cross-links.
- [ ] Keep `README.md`, `llms.txt`, and Wiki pure English.

---

## Shift-Left Positioning, Funnel & Confidentiality Rules

| Rule | Requirement |
|------|-------------|
| **Outcome-First (No Tool-Count Vanity)** | Never put raw endpoint/tool counts in titles, H1/H2, GitHub About descriptions, or above-the-fold Hero blocks. Lead with **10 years** of active top-seller automation playbooks, daily profit/risk checks, multi-platform coverage, and structured JSON output. Keep endpoint counts in technical reference sections or collapsed `<details>`. |
| **Seller Identity** | Our customers are **sellers** and automation engineers. Never call customers "buyers"; use **shoppers** for end-consumers. |
| **Honest PPC Nuance** | Never claim blanket "Zero-PPC"; note that most launches run low, controlled PPC while near-zero occurs only in select long-tail niches. |
| **Neutral Context-Window Footnote** | Note calmly that CLI JSON scripts and domain routing keep AI agent context windows lean. |
| **Confidentiality Red-Line** | Zero internal store names, private seller IDs, internal IPs, database table IDs, internal workspace paths, private ASINs, or fabricated revenue in any public file. |
| **Repo Homepage & Attribution** | GitHub Homepage points to `https://dannylydst.github.io/sorftime-data-cli/?utm_source=github_cli_about` (never directly to `open-intl.sorftime.com`). Keep X Pixel `ronno`, `Lead` event, UTM passthrough, and exact trailing `~` (`tag=REFOTllWSVA~`, never `%7E`). |
| **Repo Metadata Limits** | Description max **350 chars** (`gh repo view --json description`). Topics max **20** (`gh repo view --json repositoryTopics`). |

---

## Visual QA Gate (Light VI + Dual-Stage Live-Host Audit)

- All `og-card.png` cards, social graphics, and `gh-pages/index.html` follow Sorftime's **light-background VI** (`#F5F7FA` / `#FFFFFF` base, `#2E5A8C` / `#3E97D4` brand blue, original color logo).
- After publishing to `gh-pages` or X, reload the live `https://` page and inspect desktop + mobile viewports plus a 1:1 crop verifying all four edges (`top`, `bottom`, `left`, `right`) for zero clipping or overlap.

---

## npm Version Sync

When `sorftime-cli` on npm bumps:
1. Update the `sorftime-cli@X.Y.Z` reference in `SKILL.md` frontmatter and `README.md`.
2. Diff the new CLI's docs against `resources/` and update what changed.
3. Run `bash scripts/gen-index.sh` and commit the refreshed index.
4. Run `python scripts/lint_public_surfaces.py` and update `CHANGELOG.md`.
