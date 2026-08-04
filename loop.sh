#!/bin/bash
MAX_ITER=40   # 安全上限，防止失控烧钱

for i in $(seq 1 $MAX_ITER); do
  echo "===== 第 $i 轮，$(date) ====="

  claude -p "$(cat PROMPT.md)" --dangerously-skip-permissions 2>&1 | tee -a logs.txt

  # 检测完成信号
  if grep -q "ALL_TASKS_DONE" PROGRESS.md 2>/dev/null; then
    echo "全部任务完成，循环退出 🎉"
    break
  fi

  sleep 5
done
