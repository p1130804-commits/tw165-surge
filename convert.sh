#!/usr/bin/env bash
# 把 FutaGuard 的 165 反詐騙網域清單轉成 Surge DOMAIN-SET 的「含子網域」格式（每行前面加 .）
set -euo pipefail
SRC="https://filter.futa.gg/TW165_domains.txt"
curl -fsSL --retry 3 --max-time 60 "$SRC" -o raw.txt
# 只留合法網域；轉小寫、去重
grep -E '^[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' raw.txt | tr 'A-Z' 'a-z' | sort -u > clean.txt
# 安全檢查：不能有「整個公共網域」這種會擋到大量正常網站的項目
if grep -qxE '(com|net|org|gov|edu|idv)\.tw|it\.com|eu\.cc|cn\.com|com\.(cn|hk|au)|co\.(uk|jp)|github\.io|pages\.dev|vercel\.app|netlify\.app|cloudfront\.net|cloudflare\.net|azureedge\.net|blogspot\.com|ondigitalocean\.app' clean.txt; then
  echo "清單出現公共網域，停止更新" >&2; exit 1
fi
COUNT=$(wc -l < clean.txt)
if [ "$COUNT" -lt 1000 ]; then
  echo "清單只有 $COUNT 筆，可能來源異常，停止更新" >&2; exit 1
fi
sed 's/^/./' clean.txt > TW165_suffix.txt
rm -f raw.txt clean.txt
echo "完成：$COUNT 筆"
