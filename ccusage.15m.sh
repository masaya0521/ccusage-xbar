#!/bin/bash

# <xbar.title>Claude Code Usage</xbar.title>
# <xbar.version>v1.0.0</xbar.version>
# <xbar.author>kajim</xbar.author>
# <xbar.author.github>kajim</xbar.author.github>
# <xbar.desc>Shows Claude Code API usage cost in the menu bar via ccusage</xbar.desc>
# <xbar.dependencies>node,pnpx,jq</xbar.dependencies>

export PATH="/usr/local/bin:/usr/bin:/bin:$HOME/.nodebrew/current/bin:$HOME/.local/share/pnpm:$PATH"

CCUSAGE="pnpx ccusage"
JQ="/usr/bin/jq"

# 今日の日付 (YYYYMMDD)
TODAY=$(date +%Y%m%d)
# 今月の1日 (YYYYMMDD)
MONTH_START=$(date +%Y%m01)

# 今日のコストを取得
today_json=$($CCUSAGE --json --since "$TODAY" --offline --no-color 2>/dev/null)
today_cost=$(echo "$today_json" | $JQ -r '.totals.totalCost // 0')

# 今月のコストを取得
monthly_json=$($CCUSAGE monthly --json --since "$MONTH_START" --offline --no-color 2>/dev/null)
monthly_cost=$(echo "$monthly_json" | $JQ -r '.totals.totalCost // 0')

# コストをフォーマット
format_cost() {
  printf "$%.2f" "$1"
}

today_display=$(format_cost "$today_cost")
monthly_display=$(format_cost "$monthly_cost")

# メニューバー表示
echo "CC: ${today_display} | size=13"
echo "---"
echo "Today: ${today_display} | size=14"
echo "This Month: ${monthly_display} | size=14"
echo "---"

# 今日の詳細（モデル別）
if [ "$today_json" != "" ]; then
  echo "Today's Breakdown | size=12 color=#888888"
  echo "$today_json" | $JQ -r '
    .daily[0].modelBreakdowns // [] | .[] |
    "-- \(.modelName | gsub("claude-"; "")): $\(.cost | . * 100 | round / 100) | size=12"
  ' 2>/dev/null
fi

echo "---"
echo "Refresh | refresh=true"
