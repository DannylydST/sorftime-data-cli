#!/usr/bin/env bash
set -euo pipefail

# 4-layer product go/no-go audit (~120 credits total inside the 200-credit / 7-day $0 trial):
#   Layer 1 (5 cr):  Amazon US unit economics via ProductRequest (--domain 1)
#   Layer 2 (35 cr): Reddit discussion & comment tree via --domain 801
#   Layer 3 (60 cr): Design patent keyword triage via PatentSearchFromKeyword (--domain 1, global)
#   Layer 4 (20 cr): 1688 wholesale pricing search via ProductSearchFromName + FromImage (--domain 601)

ASIN="${1:-B0CVM8TXHP}"
KEYWORD="${2:-yoga mat}"
OUTDIR="${3:-./go-nogo-$(date -u +%Y%m%d)}"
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

# 1. Amazon margin (5 credits). Note: monetary fields are integer minor units (cents: 1999 = $19.99).
sorftime api ProductRequest "{\"asin\":\"$ASIN\"}" --domain 1 > "$OUTDIR/layer1_amazon.json"
check_ok "$OUTDIR/layer1_amazon.json" "Amazon ProductRequest"

# 2. Reddit buyer pain points (25 credits search + 5 credits per RedditCommentRequest page).
sorftime api RedditPostSearch "{\"SearchName\":\"$KEYWORD\"}" --domain 801 > "$OUTDIR/layer2_reddit_posts.json"
check_ok "$OUTDIR/layer2_reddit_posts.json" "RedditPostSearch"

FIRST_REDDIT_ID=$(jq -r '.Data[0].RedditId // empty' "$OUTDIR/layer2_reddit_posts.json")
if [ -n "$FIRST_REDDIT_ID" ]; then
  sorftime api RedditCommentRequest "{\"RedditId\":\"$FIRST_REDDIT_ID\",\"Page\":1}" --domain 801 > "$OUTDIR/layer2_reddit_comments.json"
  check_ok "$OUTDIR/layer2_reddit_comments.json" "RedditCommentRequest"
fi

# 3. Design patent keyword triage (60 credits). LegalStatus=2 flags active grants for informational risk triage only, not legal advice.
sorftime api PatentSearchFromKeyword "{\"keyword\":\"$KEYWORD\",\"patentType\":[4],\"pageSize\":10}" --domain 1 > "$OUTDIR/layer3_patents.json"
check_ok "$OUTDIR/layer3_patents.json" "PatentSearchFromKeyword"

# 4. 1688 wholesale supplier cost (10 credits per query).
sorftime api ProductSearchFromName "{\"Name\":\"$KEYWORD\"}" --domain 601 > "$OUTDIR/layer4_1688.json"
check_ok "$OUTDIR/layer4_1688.json" "1688 ProductSearchFromName"

echo "Completed 4-layer audit into $OUTDIR/ (note: monetary fields use minor units / cents)."
