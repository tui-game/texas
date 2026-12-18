# 终端德州扑克 (Terminal Texas Hold'em)

跨平台（**Windows / macOS / Linux**）零依赖全屏终端**无限注德州扑克 (`tx`)**，支持 2~6 人牌桌、完整德州扑克规则（含单挑盲注、精准边池/平分结算）、智能 AI、老板键与**公网 6 位房间码 / 局域网联机**。

## 快速安装

### 一键安装（推荐）

- **macOS / Linux**：
  ```bash
  curl -fsSL https://raw.githubusercontent.com/tui-game/texas/main/install.sh | bash
  ```

- **Windows（PowerShell，推荐使用 Windows Terminal）**：
  ```powershell
  irm https://raw.githubusercontent.com/tui-game/texas/main/install.ps1 | iex
  ```

### 手动下载

前往 [**Releases 页面**](https://github.com/tui-game/texas/releases/latest) 下载对应平台压缩包，解压后运行 `tx`（Windows 为 `tx.exe`）：

| 平台 | 文件名 | 说明 |
| --- | --- | --- |
| Windows (x64) | `tx-windows-x64.zip` | 推荐使用 Windows Terminal (`wt`) 运行 `tx.exe` |
| macOS (Apple Silicon) | `tx-macos-arm64.tar.gz` | 手动解压如被拦截可执行 `xattr -d com.apple.quarantine ./tx` |
| macOS (Intel) | `tx-macos-x64.tar.gz` | 手动解压如被拦截可执行 `xattr -d com.apple.quarantine ./tx` |
| Linux (x64) | `tx-linux-x64.tar.gz` | 解压后直接运行 `./tx` |

## 怎么玩

### 1. 公网在线约局（直连 `tui-game.me`）

```bash
tx --online --name 张三          # 开公网牌桌（生成 6 位房间码，单人开局自动补 AI 至 4 人）
tx --online 482913 --name 李四   # 输入房间码入座（支持 2~6 人）
tx --online quick --name 王五    # 快速匹配
tx --online list                # 查看等待中的公开牌桌
```

### 2. 局域网联机

```bash
tx --host --name 张三                 # 房主开桌（TCP 19898 / UDP 19899）
tx --lan --name 李四                  # 自动发现加入
tx --join 192.168.1.10:19898 --name 李四
```

### 3. 单机人机

```bash
tx                                    # 默认 4 人桌 + 进阶 AI
tx --players 6 --difficulty hard      # 6 人桌 + 鲨鱼 AI
tx --players 2 --difficulty easy      # 2 人单挑 + 休闲 AI
```

## 交互快捷键

| 按键 | 功能 |
| --- | --- |
| `F` | 弃牌 |
| `C` / `Space` | 过牌 / 跟注 |
| `R` | 加注（`←/→` 调整金额，`1`/`2`/`3` 快捷底池比例，`Enter` 确认） |
| `A` | 全下 (All-In) |
| `B` / `Tab` | 老板键（瞬间切换系统日志，任意键返回） |
| `S` | 开关音效 |
| `Q` | 退出游戏 / 离开房间 |
