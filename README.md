# ccusage-xbar

macOS メニューバーに Claude Code の API 使用コストを常時表示する [xbar](https://xbarapp.com/) プラグイン。

## 表示内容

- メニューバー: 今日のコスト
- ドロップダウン: 今日のコスト、今月のコスト、モデル別内訳

## 必要なもの

- [xbar](https://xbarapp.com/)
- Node.js / pnpx
- [ccusage](https://github.com/anthropics/ccusage)
- jq

## セットアップ

```bash
# xbar をインストール
brew install --cask xbar

# プラグインディレクトリにシンボリックリンクを作成
ln -s "$(pwd)/ccusage.15m.sh" ~/Library/Application\ Support/xbar/plugins/ccusage.15m.sh
```

xbar を起動すると、メニューバーに `CC: $X.XX` が表示されます。

## 更新間隔

ファイル名の `15m` が更新間隔です。変更したい場合はファイル名を変更してください。

- `ccusage.5m.sh` → 5分ごと
- `ccusage.30m.sh` → 30分ごと
- `ccusage.1h.sh` → 1時間ごと
