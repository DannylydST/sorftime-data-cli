# Sorftime Data CLI — Automate the Profit & Survival Checks Winning Sellers Run Daily

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![GitHub Release](https://img.shields.io/github/v/release/DannylydST/sorftime-data-cli?label=Release&color=blue)](https://github.com/DannylydST/sorftime-data-cli/releases/latest)
[![Live Seller Data](https://img.shields.io/badge/Live%20Seller%20Data-JSON%20CLI%20%C2%B7%20Cron--Ready-orange)](resources/_endpoints-index.md)
[![npm](https://img.shields.io/badge/npm-sorftime--cli-red)](https://www.npmjs.com/package/sorftime-cli)
[![Free Trial](https://img.shields.io/badge/Free%20Trial-500%20Credits%20%287d%29-brightgreen)](https://open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=github_cli)

> **Built by active cross-border sellers running our own global stores on this exact stack daily.** Backed by **10 years of top-seller playbooks & 160+ data dimensions** with **continuously expanding multi-platform coverage** (Amazon, Walmart, TikTok Shop, Shopee, TEMU, 1688, and Reddit/Quora — check live index regularly for new additions). Stop scraping brittle marketplace HTML or paying $200–$300/mo for manual dashboard tabs — run deterministic, cron-ready JSON checks for hijacker watch, rival Sponsored Products ad maps, batch low-ad demand scans, 1688-to-retail spreads, and pre-deposit design-patent or shopper return Go/No-Go.
>
> One npm CLI (`sorftime api <Endpoint> '<json>'`). MIT open source. Built for cron jobs, Python/Node ETL pipelines, seller ops teams, and AI agents.
>
> 🎁 **New accounts**: [Claim 500 free credits / 7 days (2.5× standard, CLI & MCP shared) →](https://open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=github_cli) (opens the portal sign-in page — click **Sign up** with email or Google, then activate via Stripe or PayPal on Quick Start — enough for `16` full US 3-marketplace runs or `4` full Go/No-Go audits).
> 💎 **Existing accounts**: enter code **`DANNYVIP`** on Purchase Points for **+5,000 credits/mo (+20%)** on the `$29.9/mo` plan or **+10% bonus** on 1-year packs (`$29.9+`; excludes `$9.9` first-order special).

## Automate the 5 Profit & Survival Checks Winning Sellers Run Daily

1. **Overnight Hijacker & Buy Box Watch** (`ProductSellerSubscription` / `ProductSellerTasks`) — Catch unauthorized sellers before morning revenue drops.
2. **Rival SP Ad Keyword Teardown** (`ProductSPAdStructure`) — Export competitor Sponsored Products keywords, ad groups & campaigns straight to JSON/CSV.
3. **Batch Low-Ad & Unmet-Demand Discovery** (`ConsumerDemandMarketSearch` / `CategorySearchFromLowPriceMarket`) — Screen hundreds of niches on schedule without clicking UI filters.
4. **1688 Factory-to-Retail Price-Gap Scanner** (`ProductSearchFromImage` / `ProductSearchFromName` on `--domain 601` vs Amazon / Walmart / TikTok Shop) — Track landed spreads automatically.
5. **Pre-Deposit Design Patent & Shopper Return Go/No-Go** (`PatentSearchFromImage` / `PatentSearchFromKeyword` + `UnmetDemandReturnReasons`) — Gate every sourcing sheet before wiring deposits.

---

## Why Sorftime Data CLI — the raw data foundation behind Sorftime's AI agents

Sorftime serves multi-marketplace e-commerce data through two access modes. Both draw from the same 10-year top-seller data & methodology supply chain across 40+ marketplaces — but they serve different jobs:

| | **Sorftime Seller Agent** (MCP) | **Sorftime Data CLI** (this project) |
|---|---|---|
| Best for | Sellers & AI agents — out-of-the-box marketplace intelligence | Developers, data teams & enterprises — building on raw data |
| Data access | Curated intelligence + 22 analysis methodologies | **Multi-platform raw JSON, 160+ data dimensions, every field** |
| Automation | Runs inside an AI agent session | **Any pipeline**: cron, CI, shell, Python/Node, Airflow |
| Determinism | Agent interprets every call | **Reproducible**: same request → same JSON, always |
| Volume | Per-interaction | **Thousands of records per run** — `batch.sh` rate-limit-safe, resumable |
| Cost control | Per-call agent overhead | Direct metering + local caching (e.g. CategoryTree → file) |
| Customization | Tool-defined parameters | **Every parameter, every combination** — pipe straight into `jq` / Python |

**The CLI is the foundation.** The MCP agent is one consumer of this data; the CLI gives you the complete, scriptable, deterministic source. If you are building automation, ETL pipelines, internal dashboards, or monitoring — start here. [Sorftime Seller Agent (MCP)](https://github.com/DannylydST/sorftime-seller-agent) is the right choice when you want the intelligence layer out of the box.

---

## Installation

**No account yet?** Register via [open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=github_cli](https://open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=github_cli) — sign up with Google or email and activate via Stripe or PayPal on Quick Start to claim **500 free credits / 7 days** (`2.5×` default `200`, shared across CLI & MCP). Already have an international account? Enter code **`DANNYVIP`** on Purchase Points for **+5,000 credits/mo (+20%)** on `$29.9/mo` or **+10% bonus** on 1-year packs (`$29.9+`; excludes `$9.9` first-order special). Mainland-China users: [open.sorftime.com](https://open.sorftime.com) (phone/WeChat sign-up, CNY payment); both sites issue the Account-SK used by the same CLI gateway.

```bash
npm install -g sorftime-cli
# Mainland China and npm is slow? Add: --registry=https://registry.npmmirror.com

# Configure a profile (Account-SK from your Sorftime dashboard — open-intl.sorftime.com or open.sorftime.com)
sorftime add myprofile <your-account-sk>
sorftime use myprofile
```

**Self-check**: `bash scripts/doctor.sh --connect` verifies install, profile, and live connectivity — and tells you exactly what to fix if anything is missing. On Windows without Git Bash, run the native PowerShell equivalent: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/doctor.ps1 -Connect`.

---

## 5-minute Quickstart

```bash
# 1. Query the category Best Seller Top 100
sorftime api CategoryRequest '{"nodeId": "3743561"}' --domain 1

# 2. Query a single product's details
sorftime api ProductRequest '{"asin": "B0CVM8TXHP"}' --domain 1

# 3. Query the details of the keyword "power bank"
sorftime api KeywordRequest '{"keyword": "power bank"}' --domain 1

# 4. Multi-condition combined filter (keyword: power bank + price range: 20-50 + monthly sales > 500)
sorftime api ProductSearch '{"keyword":"power bank","PriceRangeMin":20,"PriceRangeMax":50,"MonthSaleVolumeRangeMin":500}' --domain 1
```

For raw CLI output (progress lines on stderr, JSON on stdout), pipe through `scripts/call.sh` instead — it drops the noise and pretty-prints the JSON, plus returns a meaningful exit code.

---


<details>
<summary>Release History (v1.4.0 – v1.8.6)</summary>

## 🆕 What's New (December 18, 2026) — v1.8.6: 19 New Endpoints (Consumer Demand · Unmet Demand · Low-Price Products · By-Name Search)

- **🔎 Amazon consumer & unmet demand family (+10, new doc [`resources/amazon-consumer-demand-api.md`](resources/amazon-consumer-demand-api.md))**: `ConsumerDemandMarketSearch` (demand-market filter, 25 credits), `ConsumerDemandSearch` (by NodeId / ASIN / keyword, 10 credits), `ConsumerDemandProductRequest` (Top products under a demand, 25), `UnmetDemandRequest` (25), `UnmetDemandSearchFromName` (25), `UnmetDemandTrend` (25), `UnmetDemandKeywords` (25), `UnmetDemandReviewInsights` (25), `UnmetDemandReturnReasons` (20), `UnmetDemandTopProducts` (25) — a shared `DemandId` links the family; **US-only** (domain 1 verified; domain 2 returns `401`).
- **🏷️ Amazon category / product / keyword (+5)**: `CategorySearchFromTopNode` (5 credits), `SearchCategoriesBroadly` (5), `LowPriceProductRequest` (Low-Price Market / Haul product list by node, 5), `ASINRelatedExposure` (detail-page related-position exposure, last 7 days, 5), `KeywordSearchFromName` (natural-language keyword search, 5).
- **🛍️ Other platforms (+4)**: Shopee `ShopSearch` (50 credits, live data), TikTok `ShopQuery` (5 credits, live data), Walmart `CategoryReportDetail` (5 credits, live data), Temu `ShopSearch` (documented; live 2026-12-18 returns `Code=11 No data available` — data backfilling, not an error).
- **✅ Endpoint count: 148 → 167** (Amazon 74 → 89; Shopee 17 → 18; Walmart 19 → 20; Temu 12 → 13; TikTok 21 → 22). All 19 new endpoints probed live on 2026-12-18.
- **[Full changelog →](CHANGELOG.md)**

---

## 🆕 What's New (December 1, 2026) — v1.8.4: Windows / PowerShell 5.1 Support

- **🪟 PowerShell 5.1 JSON passing fixed (documented)**: single-quoted JSON loses its inner double quotes on Windows (rc=1). Use the verified JSON5 form `"{asin: 'B0X'}"` or the escaped form `'{\"asin\":\"B0X\"}'` — both work on 5.1 and 7+.
- **🩺 `scripts/doctor.ps1`** — native PowerShell self-check (node/npm/CLI/profile, `-Connect` validates `Code=0`) with no bash or WSL needed.
- **🛡️ Antigravity terminal-sandbox note** — `sorftime` inside the sandbox exits with `0xC0000142`; disable `enableTerminalSandbox`.
- **[Full changelog →](CHANGELOG.md)**

---

## 🆕 What's New (November 26, 2026) — v1.8.3: 9 New Endpoints + Unified Credit Billing

- **🆕 9 new endpoints documented** (live-verified against the official catalog and the gateway): `CategoryProductsReport` (category market overview snapshot), `CategorySearchFromLowPriceMarket` (Low-Price-Market category search), `KeywordSearchProduct` (15-day search-result products, ABA hot words), `KeywordTrendRequest` (search volume / rank / CPC trend), `ProductSPAdStructure` (competitor SP ad structure by ASIN), `SellerDetail` (single seller profile), `VariationSalesTrendRequest` (variant monthly sales trend), plus account-side `CoinStreamMonth` and `CoinUsage` (credit ledger from 2026-11-23; earlier data via `CoinStream`).
- **💳 Unified credit billing**: all remaining request-quantity wording converted to credits (1 request = 5 credits); credit-metered endpoints unchanged. `KeywordTrendRequest` bills 5 credits monthly / 10 weekly.
- **🪦 `ShopSearchFromName` retired** (404 on the gateway) — use `ShopSearch`.
- **✅ Endpoint count: 139 → 148** (Amazon 67 → 74).
- **[Full changelog →](CHANGELOG.md)**

---

## 🆕 What's New (October 27, 2026) — v1.8.0: Patent Endpoints + Keyword Type Fields

- **⚖️ +3 Amazon patent endpoints** (live-verified): `PatentSearchFromImage` (design-patent image search, up to 100 hits with `Similarity`; `QueryMode` is effectively required), `PatentSearchFromKeyword` (keyword/company/person/publication-number search, ≤30 per page, filters for patent type/legal status/country/applicant/classification), `PatentRequest` (full detail by publication number — type, inventor, LOC/IPC/CPC classes, legal status, dates, images). Data via Zhihuiya. New guide: [`resources/amazon-patent-api.md`](resources/amazon-patent-api.md).
- **🔎 `ASINRequestKeyword` new response fields**: `KeywordType` (array, e.g. steady-conversion / primary-traffic labels returned by the API) and `OrganicTrafficRatio` (traffic contribution %), plus top-level `SearchConversionRate`.
- **✅ Endpoint count: 136 → 139** (Amazon 64 → 67).
- **[Full changelog →](CHANGELOG.md)**

---

## What's New (October 22, 2026) — v1.7.0: Realtime Keyword SERP Collection

- **⚡ +3 Amazon endpoints** (live-verified end-to-end): the realtime keyword trio — `KeywordSearchRealtimeRequest` (submit a live SERP collection for **any keyword**, batch supported, PC/mobile modes with the monitoring-family area codes), `KeywordSearchRealtimeRequestStatusQuery` (poll task status, free), `KeywordSearchRealtimeRequestCollection` (fetch completed results, free — compact 13-column rows: ASIN, image, title, ad/badge flags, position, stars, ratings, price, Prime). 8 Amazon sites verified (US/GB/DE/FR/CA/JP/ES/IT). Full params, timing, and column map in [`resources/amazon-keyword-api.md`](resources/amazon-keyword-api.md) §5.
- **✅ Endpoint count: 133 → 136** (Amazon 61 → 64).
- **[Full changelog →](CHANGELOG.md)**

---

## What's New (October 12, 2026) — v1.6.0: Social Media Endpoints (Reddit & Quora)

- **🗣️ +6 social endpoints** (live-verified): the Reddit trio (`RedditPostSearch` / `RedditPostRequest` / `RedditCommentRequest`, domain=801) and the Quora trio (`QuoraQuestionSearch` / `QuoraQuestionRequest` / `QuoraAnswerRequest`, domain=802). Searches cost 5 credits, detail calls 1; Reddit IDs carry the `t3_` prefix, Quora IDs are numeric; comments include `ParentCommentId` for thread reconstruction. New [`resources/social-api.md`](resources/social-api.md) covers params, pricing, and a sentiment-mining workflow.
- **✅ Endpoint count: 127 → 133**; `_common.md` gains the §5d social domain table (803-810 verified absent).
- **[Full changelog →](CHANGELOG.md)**

---

## What's New (October 10, 2026) — v1.4.0: Seller/Brand & TikTok By-Name Families

- **🔍 Amazon seller & brand dimension (4 new endpoints)**: `SellerSearch` (40+ filters mirroring the MCP `seller_search`), `SellerSearchFromName`, `SellerRequest`, `BrandRequest`. All verified live on the gateway; seller search returns `Code 694` (data package) on our test account — status documented honestly.
- **🎵 TikTok by-name search (4 new endpoints)**: `AuthorSearchFromName`, `BrandSearchFromName`, `VideoSearchFromName` — verified with real data (`{"Name": "Anker", "QueryType": 1}`, 2 credits each), plus `ShopSearchFromName` (package-gated). TikTok file now covers 21 endpoints.
- **✅ Full live re-sweep**: all previously documented endpoints re-verified alive with correct `--domain` routing — zero removals. Unique endpoint count: 119 → **127**.
- **[Full changelog →](CHANGELOG.md)**

---

## What's New (August 24, 2026)

- **➕ Walmart search-by-name endpoints** — `CategorySearchFromName` (find category NodePath by name) and `ProductSearchFromName` (up to ~100 products by name); endpoint coverage grows to **119 unique endpoints**.
- **🩺 Clearer error guidance** — error `694` now documented as "insufficient credits *or* API not activated"; onboarding adds a 401 troubleshooting note (MCP key vs Account-SK).
- **📝 Docs accuracy** — endpoint-name casing at the gateway corrected (routing is case-insensitive); Amazon `AlexaQuestionsQuery` marked deprecated in favor of `AlexaQuestionsCollectionResultQuery`.

[Full changelog →](CHANGELOG.md)

> Based on the npm package `sorftime-cli@1.0.0` (unified entry point `sorftime api <Endpoint> '<json>'`), covering **167 unique** Sorftime multi-marketplace e-commerce data endpoints: Amazon 89 + Shopee 18 + Walmart 20 + 1688 9 + Temu 13 + TikTok 22 + Social 6 (per-platform counts include the 5 shared cross-platform account endpoints CoinQuery/CoinStream/RequestStreamMonth/CoinStreamMonth/CoinUsage, counted once).

For the full index (discovery path, recipes, all endpoint references), see [SKILL.md](SKILL.md).

---

</details>

---

## Bundled Helper Scripts (`scripts/`)

All bash scripts are POSIX bash 4+ (macOS / Linux / Windows Git Bash / WSL), and `doctor.ps1` covers Windows PowerShell 5.1+ without bash. They wrap the raw `sorftime api` command with output cleaning, error handling, and convenience features.

| Script | One-liner |
|---|---|
| `scripts/call.sh` | Single API call with auto-cleaned output (drops ANSI colors and progress lines), JSON pretty-print, business-error exit code 2, optional retry |
| `scripts/one.sh` | One-line status query: `one ProductRequest B0CVM8TXHP` → 11 key fields (title/price/sales/rating/...) for a single ASIN / keyword / category |
| `scripts/batch.sh` | **Generic batch runner**: `batch.sh ProductRequest asins.txt --param asin --out out.jsonl` — loop any endpoint over a file with rate limiting, retries, resume (`--resume`), dry-run (`--dry-run`) |
| `scripts/doctor.sh` | **Environment self-check**: `doctor.sh --connect` — node/npm/CLI version/profile/live call, with install hints on failure |
| `scripts/doctor.ps1` | **Windows-native self-check** (PowerShell 5.1+, no bash/WSL): same checks as `doctor.sh`; `-Connect` runs a live `CoinQuery` call and validates `Code=0` |
| `scripts/decode.sh` | Error-code dictionary: `decode 10` → meaning + troubleshooting (no API call needed) |
| `scripts/gen-index.sh` | Auto-generates the endpoint count matrix (`resources/_endpoints-index.md`) — run after any resources update |
| `scripts/_lib.sh` | Shared library sourced by all scripts — defines `call_api` / `_pyq` / `py_field` / `py_to_csv` helpers |

**Exit codes (applies to `call.sh` / `one.sh`)**:

- `0` — API `code=0` (success)
- `2` — API `code≠0` (business error, message written to stderr)
- `3` — Bad input (missing parameter / invalid endpoint name format)
- `4` — Network / CLI error (automatic retry with `--retries N`)

**Typical usage**:

```bash
# Raw (stdout is already clean JSON; stderr carries progress lines)
sorftime api ProductRequest '{"asin":"B0CVM8TXHP"}' --domain 1 | jq .

# After (1 line + checkable exit code)
scripts/one.sh ProductRequest B0CVM8TXHP
```

Full docs: `scripts/call.sh --help` / `scripts/one.sh --help` / `scripts/decode.sh --help`.

---

## Common Field-Naming Pitfalls

Sorftime API field names are non-standard. Common pitfalls — check this before searching for a field:

| What you're looking for | Actual field name |
|---|---|
| price, Price | `SalesPrice` |
| monthly sales, Monthly sales | `ListingSalesVolumeOfMonth` |
| reviews, Review count | `Ratings` |
| review count | `RatingsCount` |
| seller, Buybox seller | `BuyboxSeller` |
| brand | `Brand` |
| FBA | `IsFBA` |

For the full alias table, see [`resources/_field_aliases.md`](resources/_field_aliases.md).

**Can't find a field?**:

1. Look it up in `resources/_field_aliases.md`.
2. Call the endpoint and inspect the JSON yourself — the alias table covers the common cases but is not exhaustive.

---

## Large-Data Handling (Category Tree, etc.)

The Amazon category tree (`CategoryTree`) can be up to ~10MB / several hundred thousand lines. **Don't load it all at once — query just the node you need**.

```bash
# First pull, save to local cache
sorftime api CategoryTree --domain 1 | jq . > category-tree-us.json

# On-demand jq query of a specific node
cat category-tree-us.json | jq '.data[] | select(.NodeId=="3743561")'

# Refresh cache
sorftime api CategoryTree --domain 1 | jq . > category-tree-us.json
```

**When to use a cache vs calling the API directly**:

- Large response (> 10KB) and infrequently changing → use local cache
- Only need a specific node/entry → use jq query, don't read in full
- High real-time demand (price, sales) → call API directly, no cache
- Category tree is the best cache candidate: large, slow-changing, usually only a few nodes are needed

---

## Batch Operations (with Rate-Limit Safety)

`CategoryTree` and similar large endpoints are best handled one-shot. For high-volume batch queries (e.g. 200 ASINs):

```bash
# Batch product base info
while read asin; do
  sorftime api ProductRequest "{\"asin\":\"$asin\"}" --domain 1
  sleep 1
done < asins.txt
```

**Always add `sleep 1` between requests** to stay clear of the per-profile rate limit (default rate-limit errors: code 500 / 501 / 694 — see [`resources/_common.md`](resources/_common.md) §7 for the full list, §8 for QPM/concurrency).

For retry / failure-log automation, wrap calls with `scripts/call.sh --retries N`. For very large batches, see the recipe book at [`resources/use-cases.md`](resources/use-cases.md).

---

## Domain Quick Reference

Full table in [`resources/_common.md`](resources/_common.md). Most-used values:

| Platform | domain | Description |
|---|---|---|
| Amazon US | 1 | US site |
| Amazon UK | 2 | UK site |
| Amazon DE | 3 | Germany site |
| Amazon FR | 4 | France site |
| Amazon JP | 7 | Japan site |
| Shopee VN | 201 | Vietnam site |
| Shopee TH | 204 | Thailand site |
| Shopee SG | 202 | Singapore site |
| Shopee MY | 203 | Malaysia site |
| Walmart US | 21 | US site (the only Walmart site currently open) |
| 1688 | 601 | 1688 sourcing platform (China) |
| Temu US | 701 | US site |
| Temu EU | 705 | EU site |
| TikTok US | 301 | US site (only site supporting AuthorRequest / VideoRequest / VideoTagSearch) |

---

## File Index

```
sorftime-cli/
├── SKILL.md                                 # Main index (discovery path, recipes, endpoint catalog)
├── README.md                                # This file: human quick reference
├── trigger-eval.json                        # Trigger evaluation queries
├── resources/
│   ├── _common.md                           # Domain table, error codes, response structure, CLI template
│   ├── _field_aliases.md                    # Field alias mapping
│   ├── account.md                           # Cross-platform account management (5 endpoints)
│   ├── amazon-category-api.md               # Amazon category (12 endpoints)
│   ├── amazon-consumer-demand-api.md        # Amazon consumer/unmet demand (10 endpoints, US only)
│   ├── amazon-product-api.md                # Amazon product (26 endpoints)
│   ├── amazon-keyword-api.md                # Amazon keyword (18 endpoints, incl. realtime SERP trio)
│   ├── amazon-alexa-api.md                  # Amazon Alexa question (4 endpoints)
│   ├── amazon-ai-api.md                     # Amazon AI interpretation (2 endpoints)
│   ├── amazon-monitoring-api.md             # Amazon monitoring (14 endpoints)
│   ├── amazon-data-types.md                 # Amazon data type definitions
│   ├── amazon-recipes.md                    # Multi-endpoint orchestration recipes
│   ├── shopee-api.md                        # Shopee (18 endpoints)
│   ├── shopee-data-types.md                 # Shopee data type definitions
│   ├── walmart-api.md                       # Walmart (20 endpoints)
│   ├── walmart-data-types.md                # Walmart data type definitions
│   ├── 1688-api.md                          # 1688 (9 endpoints)
│   ├── temu-api.md                          # Temu (13 endpoints)
│   ├── temu-data-types.md                   # Temu data type definitions
│   ├── tiktok-api.md                        # TikTok (22 endpoints)
│   ├── tiktok-data-types.md                 # TikTok data type definitions
│   └── use-cases.md                         # Use case documentation / recipes
└── scripts/
    ├── _lib.sh                              # Shared bash library (sourced by the others)
    ├── call.sh                              # Single API call wrapper
    ├── one.sh                               # One-line status query
    ├── batch.sh                             # Generic batch runner (rate limit / retry / resume / dry-run)
    ├── doctor.sh                            # Environment self-check with onboarding hints
    ├── doctor.ps1                           # Windows PowerShell 5.1+ self-check (no bash needed)
    ├── decode.sh                            # Error-code dictionary
    └── gen-index.sh                         # Endpoint count matrix generator
```

---

## Common Questions

- **Returns `HTTP 401` on all calls** — You likely configured an MCP key instead of an **Account-SK**. Copy the Account-SK from your [open-intl.sorftime.com](https://open-intl.sorftime.com) or [open.sorftime.com](https://open.sorftime.com) dashboard and re-run `sorftime add myprofile <account-sk>`.
- **PowerShell 5.1 returns `rc=1` parameter error** — Single-quoted JSON strips inner double quotes on PowerShell 5.1. Pass JSON5 syntax instead: `sorftime api ProductRequest "{asin: 'B0X'}" --domain 1`, and run `scripts/doctor.ps1 -Connect`.
- **Exits silently with `0xC0000142` in Windows Antigravity terminal** — Set `"enableTerminalSandbox": false` in `~/.gemini/config/config.json`.

- **Returns `code=11` "no data available"** — The ASIN / category has no data in the Sorftime library. Try another ASIN that has data.
- **Returns `code=401` "endpoint not open"** — The endpoint (e.g. `ProductTrend`) is not open on your plan, or the chosen domain does not support it.
- **Returns `code=10` "parameter error"** — Check the JSON parameter format (single-quoted, PascalCase endpoint name).
- **Request rate** — Default per-profile rate limit is conservative; use `sleep 1` between batch calls. Rate-limit error codes: 500 / 501 / 694.
- **Can't find a field** — Check `resources/_field_aliases.md` first; the endpoint may return it under a different name.
- **Large responses** — Use a local cache (see "Large-Data Handling" above) and `jq` to extract just the node you need.
- **Want a one-line status query** — Use `scripts/one.sh <Endpoint> <ID>` instead of a raw `sorftime api ... | jq`.

For detailed troubleshooting, see [`resources/_common.md`](resources/_common.md) §7 (error codes) and §8 (rate limits).

## 📖 Documentation & Community

- **[Wiki](https://github.com/DannylydST/sorftime-data-cli/wiki)** — Quickstart, endpoints guide, 4-layer sourcing & FBA dim audit, CLI vs. MCP FAQ
- **[Structured Docs Hub (GitHub Pages)](https://dannylydst.github.io/sorftime-data-cli/)** — Search-friendly overview, FAQ schema, and runnable CLI recipes
- **[Discussions (Q&A & Recipes)](https://github.com/DannylydST/sorftime-data-cli/discussions)** — Ask setup questions and browse pinned Bash / PowerShell guides
- **[AI Index (`llms.txt`)](llms.txt)** · **[Full AI Reference (`llms-full.txt`)](llms-full.txt)** — Machine-readable specs for AI search and coding agents
- **[SECURITY.md](SECURITY.md)** · **[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)** · **[CONTRIBUTING.md](CONTRIBUTING.md)**
---

## 📄 License

MIT © [DannylydST](https://github.com/DannylydST) · Sorftime Data Technology

---

*Built for automation. Across 6+ global marketplaces & social channels. Open source.*
