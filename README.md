# claude-code-power-pack-v2

[claude-code-power-pack](https://github.com/JunCola1017/claude-code-power-pack)（v1：11個のスラッシュコマンド集）の続編。
副業開発の「承認ダイアログで集中が切れる」問題を解決する、Claude Code 用 hooks 集です。

5分でインストールでき、6種類の hook で1日の承認ボタン操作を体感8割削減します。

## 同梱されている hook

| Hook | 役割 | リスク |
|------|------|--------|
| `approve-write-py` | `.py` ファイルへの書き込みを自動承認 | 低 |
| `approve-write-md` | `.md` ファイルへの書き込みを自動承認 | 低 |
| `approve-bash-test` | `pytest` / `npm test` / `cargo test` の実行を自動承認 | 低 |
| `approve-bash-lint` | `ruff` / `eslint` / `prettier --check` の実行を自動承認 | 低 |
| `post-format` | ファイル保存後に `prettier` / `black` を自動実行 | 中 |
| `stop-summary` | セッション終了時に変更ファイルを一覧表示 | なし |

すべてを入れる必要はありません。最初は `approve-bash-test` だけから始めるのがおすすめです。

## インストール

### Mac / Linux

```bash
git clone https://github.com/JunCola1017/claude-code-power-pack-v2
cd claude-code-power-pack-v2
./install.sh
```

### Windows（Git Bash 必須）

```powershell
git clone https://github.com/JunCola1017/claude-code-power-pack-v2
cd claude-code-power-pack-v2
.\install.ps1
```

インストール後、Claude Code を再起動すれば反映されます。

## 仕組み

`install.sh` / `install.ps1` は以下を行います。

- `~/.claude/hooks/` に 6 つのスクリプトをコピー
- 既存の `~/.claude/settings.json` を `.backup-YYYYMMDD-HHMMSS.json` として退避
- 6 つの hook を有効化した新しい `settings.json` を配置

既存設定は退避されるので、元に戻したくなったら `.backup-...` を rename するだけです。

## 部分採用したい場合

`settings.json` を開き、不要な hook エントリを削除するだけです。たとえば `post-format` が不要なら、`"PostToolUse"` のブロックを削除すれば OK。

## 段階的な増やし方（推奨）

1. **Day 1**：`approve-bash-test` だけ有効化
2. **Day 3**：問題なければ `approve-bash-lint` を追加
3. **Day 7**：`approve-write-py` と `approve-write-md` を追加
4. **Day 14**：`post-format` を追加
5. **任意**：`stop-summary` で振り返りの質を上げる

「全部入れる」より「1週間ごとに1つ増やす」ほうが、自分の作業に合うか確認しながら導入できます。

## v1 との関係

| | v1: claude-code-power-pack | v2: claude-code-power-pack-v2（このリポ） |
|---|---|---|
| 削減対象 | 言葉の手数（毎回プロンプトを書く） | 判断の手数（毎回承認ボタンを押す） |
| 仕組み | スラッシュコマンド11個 | hooks 6種類 |
| 効果 | 指示作成時間を80%削減 | 承認ボタン操作を80%削減 |

両方入れると、`/pp:test` でテスト呼び出し → hook が自動承認 → `/pp:review` で結果評価、という流れが確認ダイアログなしで一気通貫します。

## 関連記事

このリポジトリは note 記事と連動しています。

- v1: [「毎回同じ指示」「プロンプトを書くのが面倒」を解決したら、副業の開発速度が変わった話](https://note.com/ai_feed_log/n/n5b1f718fc722)
- v2: 「毎回承認を押す」「許可ダイアログで集中が切れる」を解決したら、副業の作業速度がさらに変わった話（公開予定）

## ライセンス

MIT
