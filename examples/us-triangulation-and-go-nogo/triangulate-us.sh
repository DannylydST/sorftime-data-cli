#!/usr/bin/env bash
set -euo pipefail

# Triangulate US product demand across Amazon US (domain 1),
# TikTok Shop US (domain 301), and Walmart US (domain 21) in 30 trial credits.

QUERY="${1:-led face mask}"
OUTDIR="${2:-./us-triangulation-$(date -u +%Y%m%d)}"
mkdir -p "$OUTDIR"

check_ok() {
  local file="$1"
  local label="$2"
  local code
  code=$(jq -r 'if .Code != null then .Code elif .code != null then .code else "missing" end' "$file")
  if [ "$code" != "0" ]; then
    echo "Error on $label (code=$code):" >&2
    cat "$file" >&2
    exit 1
  fi
}

# Note: Amazon uses lowercase "name" while TikTok Shop and Walmart expect PascalCase "Name".
sorftime api ProductSearchFromName "{\"name\":\"$QUERY\"}" --domain 1 > "$OUTDIR/amazon_us.json"
check_ok "$OUTDIR/amazon_us.json" "Amazon US"

sorftime api ProductSearchFromName "{\"Name\":\"$QUERY\"}" --domain 301 > "$OUTDIR/tiktok_us.json"
check_ok "$OUTDIR/tiktok_us.json" "TikTok Shop US"

sorftime api ProductSearchFromName "{\"Name\":\"$QUERY\"}" --domain 21 > "$OUTDIR/walmart_us.json"
check_ok "$OUTDIR/walmart_us.json" "Walmart US"

echo "Saved raw JSON snapshots to $OUTDIR/"
jq -r '.Data[:3][]? | "Amazon: \(.Asin // .asin) | $\(((.Price // .price // 0) / 100)) | mo=\(.ListingSalesVolumeOfMonth // .monthly_sale_volume // "n/a")"' "$OUTDIR/amazon_us.json" || true
jq -r '.Data[:3][]? | "TikTok: \(.ProductId // .product_id) | creators=\(.AuthorCount // .author_count // "n/a") | videos=\(.VideoCount // .video_count // "n/a") | mo=\(.MonthlySaleCount // .monthly_sale_count // "n/a")"' "$OUTDIR/tiktok_us.json" || true
jq -r '.Data[:3][]? | "Walmart: \(.ProductId // .product_id) | price=\(.Price // .price) | rollback=\(.Rollback // .rollback) | mo=\(.ListingSalesVolumeOfMonth // .listing_sales_volume_of_month // "n/a")"' "$OUTDIR/walmart_us.json" || true
