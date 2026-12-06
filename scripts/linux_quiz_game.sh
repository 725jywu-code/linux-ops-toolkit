#!/bin/bash

score=0

echo "=========================================="
echo "   歡迎來到 Linux 維運小幫手快問快答！"
echo "   輸入選項代號（1 / 2 / 3）並按 Enter"
echo "=========================================="
echo ""

echo "[第 1 題] 想查看目前各磁碟分割區的空間與使用率（易讀單位），該用哪個指令？"
echo "  1) free -h"
echo "  2) df -h"
echo "  3) grep -h"
read -p "你的答案是： " ans1
if [ "$ans1" = "2" ]; then
  echo "答對了！df -h 用來查看磁碟空間。"
  score=$((score + 1))
else
  echo "可惜～正確答案是 2) df -h（free -h 是看記憶體）。"
fi
echo ""

echo "[第 2 題] 想把檔案內容「附加」到現有檔案尾端，且不覆蓋原本內容，該用哪個符號？"
echo "  1) >"
echo "  2) >>"
echo "  3) |"
read -p "你的答案是： " ans2
if [ "$ans2" = "2" ]; then
  echo "答對了！>> 是附加寫入，> 則會覆蓋原內容。"
  score=$((score + 1))
else
  echo "可惜～正確答案是 2) >>。"
fi
echo ""

echo "[第 3 題] 在檔案裡搜尋包含 'ERROR' 的那幾行，最常用哪個指令？"
echo "  1) find"
echo "  2) touch"
echo "  3) grep"
read -p "你的答案是： " ans3
if [ "$ans3" = "3" ]; then
  echo "答對了！grep 專門用來搜尋符合條件的文字行。"
  score=$((score + 1))
else
  echo "可惜～正確答案是 3) grep。"
fi
echo ""

echo "[第 4 題] 如果打指令時漏了引號，畫面出現 '>' 卡住，怎麼快速取消這行輸入？"
echo "  1) Ctrl + C"
echo "  2) rm -rf"
echo "  3) chmod +x"
read -p "你的答案是： " ans4
if [ "$ans4" = "1" ]; then
  echo "答對了！按 Ctrl + C 可以中斷目前卡住的輸入或指令。"
  score=$((score + 1))
else
  echo "可惜～正確答案是 1) Ctrl + C。"
fi
echo ""

echo "=========================================="
echo "遊戲結束！你的得分：$score / 4"
if [ "$score" -eq 4 ]; then
  echo "等級：Linux 潛力新星！基礎觀念非常紮實！"
elif [ "$score" -ge 2 ]; then
  echo "等級：穩健進階中！再練幾次就更熟練了！"
else
  echo "等級：新手暖身中！回去翻翻剛剛的筆記再挑戰一次！"
fi
echo "=========================================="
