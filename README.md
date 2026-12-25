# dotfiles
# 開発環境・ディレクトリ運用マニュアル

## 1. 環境構成の概要
Windows本体を汚さず、開発環境と設定をすべてWSL2（Ubuntu）およびGit管理（`~/dotfiles`）に集約する構成です。

* **OS / 仮想環境**: Windows 11 + WSL2 (`Ubuntu` / user: `tahira`)
* **ターミナル**: WezTerm (`HackGen Console NF` フォント適用、起動時にWSL2へ自動接続)
* **エディタ**: Neovim (`LazyVim`)
* **バージョン管理**: `mise` (言語・CLIツールを一元管理)
* **コンテナ**: Docker Desktop (WSL2統合有効)
* **設定管理**: `~/dotfiles` (`tahira1321/dotfiles`) へシンボリックリンクで自動同期

---

## 2. アカウント・Git 自動切り替えルール
作業ディレクトリ（`~/work/` と `~/personal/`）を移動するだけで、プロンプトの見た目・コミット者情報・使用するSSH鍵が自動で切り替わります。

| 用途 | 作業ディレクトリ | プロンプト表示 | GitHub アカウント | SSH 接続ホスト |
| :--- | :--- | :--- | :--- | :--- |
| **仕事用** | `~/work/` 配下 | `[WORK]` (赤系) | `taku-hirano` | `github.com-work` |
| **プライベート用** | `~/personal/` 配下 | `[PERSONAL]` (水色系) | `tahira1321` | `github.com` |
| **共通・設定** | `~/dotfiles/` 等 | 通常表示 | `tahira1321` | `github.com` |

### クローン・リモート登録時のコマンドルール
* **仕事用リポジトリ**（URLのホスト部分を `github.com-work` にする）
  ```bash
  git clone git@github.com-work:taku-hirano/<リポジトリ名>.git
  # 新規作成時のリモート登録
  git remote add origin git@github.com-work:taku-hirano/<リポジトリ名>.git
  ```
* **プライベート用リポジトリ**（通常通り `github.com` を使う）
  ```bash
  git clone git@github.com:tahira1321/<リポジトリ名>.git
  ```

---

## 3. ディレクトリ構成と使い分け基準

### 仕事用とプライベートの境界線
迷ったときは **「将来、事業や実務の資産・権利として扱う可能性があるか？」** を基準に振り分けます。
* **`~/work/` に入れるもの**: 事業アイデアのプロトタイプ（MVP）、業務効率化ツール、顧客向け開発、事業アカウントで公開するリポジトリ。
* **`~/personal/` に入れるもの**: スキルアップ学習、純粋な趣味、イベント・ハッカソン参加、個人公開OSS。

### `~/personal/` 内の推奨サブフォルダ構成
`gitdir:~/personal/` の設定は配下のすべての階層に適用されるため、目的別に整理して運用します。

```text
~/personal/
├── study/        # 資格対策・技術書の写経・チュートリアル（例: java-practice）
├── hackathon/    # ハッカソンや短期イベントの作品（例: 2026-winter-app）
├── apps/         # 本格的に育てる個人開発アプリ・ポートフォリオ
└── sandbox/      # Git管理しない一時的な検証・実験コード（いつでも削除可）
```

---

## 4. 日常のメンテナンス・コマンド集

### 開発言語の追加・切り替え（`mise`）
* **プロジェクト単位で指定（推奨・環境を汚さない）**
  ```bash
  cd ~/work/<プロジェクト名>
  mise use java@temurin-25 python@3.12 node@lts
  ```
* **PC全体の標準（グローバル）として指定**
  ```bash
  mise use --global java@temurin-25
  ```

### 設定ファイル（`dotfiles`）の同期・バックアップ
`~/.bashrc`、`~/.config/nvim`、`~/.config/mise/config.toml` は `~/dotfiles` とシンボリックリンクで直結しているため、編集後はそのままプッシュできます。

```bash
# Windows側の .wezterm.lua を変更した場合のみ実行
sync-wezterm

# GitHub へ変更を保存
cd ~/dotfiles && git add . && git commit -m "Update config" && git push
```

### よく使うエイリアス
* `d` : `docker`
* `lg` : `lazygit`
* `open` : `explorer.exe`（現在のWSLフォルダをWindowsのエクスプローラーで開く）
