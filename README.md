## 專案架構

```text
linux-ops-toolkit/
├── README.md                 # 專案說明文件
├── .gitignore                # 排除執行時產生的暫存報告與壓縮檔
├── scripts/
│   ├── health_report.sh      # 主機健康巡檢報告自動化腳本
│   └── linux_quiz_game.sh    # Linux 維運指令互動式快問快答小遊戲
└── sample_logs/
    └── app.log               # 測試用系統日誌範例檔
功能介紹
1. 主機健康巡檢報告產生器（scripts/health_report.sh）
一鍵自動收集系統關鍵指標並產出純文字（report.txt）與深色卡片介面網頁版（report.html）巡檢報告：

磁碟空間檢查：透過 df -h 檢視各掛載點容量與使用率。

記憶體狀態監控：透過 free -h 掌握實體記憶體與 Swap 使用情況。

網路介面資訊：透過 ip a 搭配 grep -E 過濾出網卡名稱與 IP 位址。

日誌異常關鍵字過濾：自動掃描指定日誌檔中的 ERROR 與 WARN 紀錄。

2. Linux 指令快問快答小遊戲（scripts/linux_quiz_game.sh）
透過終端機互動式問答複習日常維運核心指令與排錯觀念：

運用 read -p 接收使用者輸入，搭配 if / elif / else 進行答案驗證與即時解析。

內建計分系統與能力等級評估，強化磁碟管理、重導向符號（> 與 >>）、文字搜尋（grep）及終端機中斷操作（Ctrl + C）的熟悉度。

3. 終端機人機對戰井字棋（scripts/tic_tac_toe_ai.sh）
在終端機中與電腦進行 X 對 O 的互動式井字棋對戰：

使用陣列維護九宮格盤面，搭配函式拆分畫面繪製、勝利條件判斷與輸入驗證。

內建電腦下棋策略（優先找致勝格、其次堵截玩家連線，再搶中心與角落／邊格）。

快速開始（使用方式）
在 Linux 終端機環境中切換至專案根目錄後，依序執行以下指令即可測試：

Bash
# 1. 執行主機健康巡檢腳本（預設讀取 sample_logs/app.log）
bash scripts/health_report.sh

# 2. 檢視產出的純文字巡檢報告
cat report.txt

# 3. 啟動 Linux 維運指令快問快答小遊戲
bash scripts/linux_quiz_game.sh
