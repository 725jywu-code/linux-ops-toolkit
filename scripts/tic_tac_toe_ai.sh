#!/bin/bash

board=("1" "2" "3" "4" "5" "6" "7" "8" "9")
human="X"
ai="O"
moves=0

lines=(
  "0 1 2" "3 4 5" "6 7 8"
  "0 3 6" "1 4 7" "2 5 8"
  "0 4 8" "2 4 6"
)

draw_board() {
  clear 2>/dev/null || true
  echo "=== Linux 終端機井字棋（你 [X] 對 電腦 [O]）==="
  echo "輸入 1~9 選擇位置，輸入 q 離開："
  echo ""
  echo " ${board[0]} | ${board[1]} | ${board[2]} "
  echo "---+---+---"
  echo " ${board[3]} | ${board[4]} | ${board[5]} "
  echo "---+---+---"
  echo " ${board[6]} | ${board[7]} | ${board[8]} "
  echo ""
}

is_empty() {
  local idx="$1"
  [ "${board[$idx]}" != "X" ] && [ "${board[$idx]}" != "O" ]
}

check_win() {
  local p="$1"
  for line in "${lines[@]}"; do
    read -r a b c <<< "$line"
    if [ "${board[$a]}" = "$p" ] && [ "${board[$b]}" = "$p" ] && [ "${board[$c]}" = "$p" ]; then
      return 0
    fi
  done
  return 1
}

find_winning_move() {
  local p="$1"
  for line in "${lines[@]}"; do
    read -r a b c <<< "$line"
    local cells=("$a" "$b" "$c")
    local p_count=0
    local empty_idx=-1

    for idx in "${cells[@]}"; do
      if [ "${board[$idx]}" = "$p" ]; then
        p_count=$((p_count + 1))
      elif is_empty "$idx"; then
        empty_idx="$idx"
      fi
    done

    if [ "$p_count" -eq 2 ] && [ "$empty_idx" -ne -1 ]; then
      echo "$empty_idx"
      return 0
    fi
  done
  return 1
}

choose_ai_move() {
  local move=""

  # 1. 電腦自己差一格就贏，直接下那格
  move=$(find_winning_move "$ai")
  if [ -n "$move" ]; then
    echo "$move"
    return
  fi

  # 2. 玩家差一格就贏，優先去堵住
  move=$(find_winning_move "$human")
  if [ -n "$move" ]; then
    echo "$move"
    return
  fi

  # 3. 搶中心（索引 4 = 第 5 格）
  if is_empty 4; then
    echo 4
    return
  fi

  # 4. 挑剩餘可下的角落或邊格
  local preferred=(0 2 6 8 1 3 5 7)
  for idx in "${preferred[@]}"; do
    if is_empty "$idx"; then
      echo "$idx"
      return
    fi
  done
}

while true; do
  draw_board
  read -p "輪到你 [X]，請輸入格號（1-9，或 q 離開）： " choice

  if [ "$choice" = "q" ] || [ "$choice" = "Q" ]; then
    echo "已結束遊戲。"
    exit 0
  fi

  if ! [[ "$choice" =~ ^[1-9]$ ]]; then
    echo "請輸入 1 到 9 的數字！"
    sleep 1
    continue
  fi

  idx=$((choice - 1))
  if ! is_empty "$idx"; then
    echo "這格已經下過了，換一格！"
    sleep 1
    continue
  fi

  board[$idx]="$human"
  moves=$((moves + 1))

  if check_win "$human"; then
    draw_board
    echo "太強了！你 [X] 擊敗電腦 [O] 獲勝！"
    exit 0
  fi

  if [ "$moves" -eq 9 ]; then
    draw_board
    echo "平手！棋盤已滿。"
    exit 0
  fi

  draw_board
  echo "電腦 [O] 正在思考..."
  sleep 0.6
  ai_idx=$(choose_ai_move)
  board[$ai_idx]="$ai"
  moves=$((moves + 1))

  if check_win "$ai"; then
    draw_board
    echo "電腦 [O] 連線獲勝！再挑戰一局看看。"
    exit 0
  fi

  if [ "$moves" -eq 9 ]; then
    draw_board
    echo "平手！棋盤已滿。"
    exit 0
  fi
done
