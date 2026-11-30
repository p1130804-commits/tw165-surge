# tw165-surge

台灣 165 反詐騙公告網域，轉成 Surge `DOMAIN-SET` 可用的「含子網域」格式（每行前面加 `.`，例如 `.scam.com` 會同時擋 `scam.com` 與 `www.scam.com`）。

- 來源：[FutaGuard / LowTechFilter](https://github.com/FutaGuard/LowTechFilter) 的 `TW165_domains.txt`（資料由台灣 165 反詐騙提供），依 Apache License 2.0 使用
- 每天台灣時間 04:17 由 GitHub Actions 自動更新；來源異常（筆數過少或出現公共網域）時不更新

Surge 用法：

```
DOMAIN-SET,https://raw.githubusercontent.com/p1130804-commits/tw165-surge/refs/heads/main/TW165_suffix.txt,REJECT
```
