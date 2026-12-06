#!/bin/bash

OUT_TXT="report.txt"
OUT_HTML="report.html"
LOG_FILE="${1:-sample_logs/app.log}"

{
  echo "=========================================="
  echo "Linux 主機健康巡檢報告"
  echo "產生時間: $(date)"
  echo "目前使用者: $USER | 主機名稱: $(hostname)"
  echo "=========================================="
  echo ""
  echo "[1. 磁碟空間 df -h]"
  df -h
  echo ""
  echo "[2. 記憶體狀態 free -h]"
  free -h
  echo ""
  echo "[3. 網路介面 ip a]"
  ip a | grep -E "inet |^[0-9]+:"
  echo ""
  echo "[4. 關鍵字錯誤搜尋 grep ERROR|WARN]"
  if [ -f "$LOG_FILE" ]; then
    grep -E "ERROR|WARN" "$LOG_FILE" || echo "無 ERROR 或 WARN"
  else
    echo "找不到日誌檔：$LOG_FILE"
  fi
} > "$OUT_TXT"

cat << HTML_EOF > "$OUT_HTML"
<!DOCTYPE html>
<html lang="zh-Hant">
<head>
  <meta charset="UTF-8">
  <title>Linux 主機巡檢報告</title>
  <style>
    body { font-family: monospace; background: #111827; color: #e5e7eb; padding: 24px; }
    .card { background: #1f2937; padding: 16px; border-radius: 8px; border: 1px solid #374151; }
    h1 { color: #34d399; margin-top: 0; }
    pre { white-space: pre-wrap; line-height: 1.5; }
  </style>
</head>
<body>
  <div class="card">
    <h1>Linux 主機巡檢報告</h1>
    <pre>$(cat "$OUT_TXT")</pre>
  </div>
</body>
</html>
HTML_EOF

echo "報告已產生：$OUT_TXT 與 $OUT_HTML"
