# US Triangulation & 4-Layer Go/No-Go Examples (`sorftime-data-cli`)

Runnable shell workflows and a verified live output snapshot showing how to run multi-marketplace demand checks and a 4-layer pre-deposit product audit inside the `500`-credit / 7-day trial via [open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=github_cli](https://open-intl.sorftime.com/?tag=REFOTllWSVA~&utm_source=github_cli) (`2.5×` the `200` default — enough for `16` triangulation runs or `4` full Go/No-Go audits; existing accounts can enter `DANNYVIP` on Purchase Points for `+20%` monthly or `+10%` on 1-year packs `$29.9+`).

---

## 1. Workflow A: 3-Marketplace US Demand Triangulation (`30 credits`)

Run `./triangulate-us.sh "led face mask"` to inspect Amazon US (`--domain 1`), TikTok Shop US (`--domain 301`), and Walmart US (`--domain 21`) side by side:

```bash
chmod +x triangulate-us.sh
./triangulate-us.sh "led face mask"
```

### Live Output Comparison (`sample-led-face-mask-2026-12-16.json`, Snapshot: `2026-12-16 UTC`)

| Channel | Identifier | Price | Volume Signal | Key Diagnostic |
|---|---|---:|---:|---|
| **Amazon US** (`--domain 1`) | `B0GYCXS7W5` (XSSNVV) | `$149.99` | `7,989`/mo | FBA `$5.94`, `177` reviews, `4.8` stars — strong demand before deep review lock-in |
| **Amazon US** (`--domain 1`) | `B0FSDMPGCW` (wavytalk) | `$99.97` | `13,310`/mo | FBA `$7.54`, `506` reviews, `4.0` stars — active category benchmark |
| **TikTok Shop US** (`--domain 301`) | `1731029020925268225` | `$189.99` | `25`/mo (`0`/wk) | `50` creators / `71` videos already posted yet weekly traction stalled at `0` |
| **TikTok Shop US** (`--domain 301`) | `1732393901530517730` | `$24.90` | `88`/mo (`30`/wk) | `1` creator / `1` video — early organic lift at entry pricing |
| **Walmart US** (`--domain 21`) | `17408910525` | `$84.99` | `1,326`/mo | `137` reviews, `Rollback=false`, `Clearance=false` — clean non-promo floor |

---

## 2. Workflow B: 4-Layer Go/No-Go Product Audit (`120 credits`)

Run `./go-nogo-4layer.sh "B0CVM8TXHP" "yoga mat"` before wiring supplier deposits:

1. **Amazon margin (`5 cr`)**: `ProductRequest` (`--domain 1`) for `SalesPrice`, `FbaFee`, `PlatformFee`, `Profit`, and `ProfitRate`.
2. **Reddit pain tree (`35 cr`)**: `RedditPostSearch` (`25 cr`, `--domain 801`) followed by `RedditCommentRequest` (`5 cr/page`) via `ParentCommentId`.
3. **Design patent risk triage (`60 cr`)**: `PatentSearchFromKeyword` (`--domain 1`, `"patentType":[4]`). Note: `LegalStatus=2` flags active grants for informational risk triage only and is not legal advice.
4. **1688 wholesale check (`20 cr`)**: `ProductSearchFromName` / `ProductSearchFromImage` (`--domain 601`) for `WholesalePriceRange` and `MinOrderQuantity`.

---

## 3. Silent Traps Checked by Both Scripts

- **Envelope casing switch**: Responses return PascalCase `Code` on success and camelCase `code` on errors; check with `jq -r '.Code // .code'`.
- **Minor currency units**: Raw API monetary fields return integer cents (`1999 = $19.99`).
- **Empty ID no-op**: Calling detail endpoints with an empty ID returns `Code: 0` with empty data instead of failing loudly.
- **Image patent query mode**: `PatentSearchFromImage` returns `Data: null` if `queryMode` (`1` or `2`) is omitted; `ClassNo` must be passed as a string (`"07-01"`).
- **Windows PowerShell 5.1 quoting**: Pass JSON5 inside double quotes so inner quotes survive argument parsing:
  ```powershell
  sorftime api ProductRequest "{asin: 'B0CVM8TXHP'}" --domain 1
  ```
