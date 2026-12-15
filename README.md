# Grok Bot AI 員工包（完整版）v1.6

這是「Grok Bot AI 員工包」完整版：一整組 AI 員工的技能、角色和一步一步的教學，裝進你自己的 Grok Bot，做出會幫你做事的 AI 員工。每件事都先給你看草稿，你說可以才送出。

完整版就放在 `進階版/` 資料夾裡（流程 0–12、44 個技能、總經理＋各位員工）。

---

## 用 Grok Bot 安裝（兩步）

**第 1 步：先把檔案下載到你的電腦。** 點這個連結下載 zip，下載後解壓縮（在檔案上按右鍵，選「解壓縮」或「全部解壓縮」）：

https://github.com/and3330/ANANCOOL/raw/main/downloads/advanced-zh.zip

> 為什麼要下載？流程 1 裝技能時，要把技能資料夾一批一批拖進 Grok Bot 的對話框。只貼網址的話，你手上沒有資料夾可以拖。

**第 2 步：把下面這句整段複製，貼給你的 Grok Bot。** 它會讀這個儲存庫裡的教學，從流程 0 開始一次帶你做一步。（也可以照解壓出來的「② 交給AI帶你做.txt」，直接把整個 zip 拖進對話框。）

```
請到 https://github.com/and3330/ANANCOOL 讀取「進階版/③ 給AI讀的資料/AI帶我做.md」，照著一步一步帶我安裝員工包。
```

> 金鑰、密碼、驗證碼不要貼進聊天。註冊、付款、發文這些事，AI 會停下來讓你自己做。

開始前，先看 `進階版/③ 給AI讀的資料/00_讀我/00_先確認你能用.md`，確認你的方案和地區能用。

---

## 用 Claude Code、Codex 或其他 AI

```bash
git clone https://github.com/and3330/ANANCOOL.git
cd "ANANCOOL/進階版/③ 給AI讀的資料"
claude                                   # 或 codex
```

進去之後貼上：

```
請讀 AI帶我做.md，一步一步帶我做
```

- 入口檔是 `③ 給AI讀的資料/AI帶我做.md`。同一個資料夾裡的 `AGENTS.md`、`CLAUDE.md` 也都指向它，AI 打開資料夾就會知道從哪裡開始。
- 用 Grok Bot 以外的平台，一樣要先 `git clone`（或下載上面的 zip 解壓縮），電腦裡才有檔案。
- 用 Claude Code：另外看 `③ 給AI讀的資料/Claude Code 補充包/安裝說明.md`，AI 會照 `Claude Code 補充包/AI帶我做-ClaudeCode.md` 帶你。
- 用 Codex、Manus 等其他平台：看 `③ 給AI讀的資料/其他平台怎麼用/01_其他平台怎麼用.md`。
- 不想用 AI：打開 `進階版/① 先看我（圖文教學）.pdf`，一頁一頁照著做。

---

## 能做的事

流程 0–12：註冊平台、裝技能、裝角色、綁定、第一次試跑、生圖（Atlas Cloud）、發文回文（Zernio）、開發客戶（Resend）、數據小鎮（Supabase＋Vercel）、生成影片（HyperFrames／Remotion＋ElevenLabs）、電商詳情頁、廣告數據分析（Apify）、投廣告（Meta）。

---

## 資料夾

| 路徑 | 內容 |
|---|---|
| `進階版/` | 完整版（繁中） |
| `en/advanced/` | Full edition（English） |
| `downloads/` | 兩個原始 zip（繁中、英文），可直接下載 |

每一版裡面都是：

- `① 先看我（圖文教學）.pdf`：給人看的圖文教學
- `② 交給AI帶你做.txt`：怎麼讓 AI 帶你做
- `③ 給AI讀的資料/`：給 AI 讀的全部資料（技能、角色、提示詞、檢查清單）

授權請看 `進階版/③ 給AI讀的資料/授權條款.txt`（英文版是 `en/advanced/③ Files for your AI/License.txt`）。

---

## English

**Grok Bot AI Employee Pack (Full edition) v1.6** — skills, roles and step-by-step guides that turn your own Grok Bot into a team of AI employees. Everything is shown to you as a draft first; nothing is sent until you approve.

**Install with Grok Bot (two steps)**

1. Download the zip and unzip it on your computer: https://github.com/and3330/ANANCOOL/raw/main/downloads/advanced-en.zip
   You need the files on your computer: in flow 1 you drag the skill folders into the Grok Bot chat one batch at a time.
2. Paste this to your Grok Bot (or, as "② Let AI guide you.txt" says, drag the whole zip into the chat):

```
Please go to https://github.com/and3330/ANANCOOL, read "en/advanced/③ Files for your AI/AI-guide-me.md", and walk me through installing the employee pack one step at a time.
```

**Claude Code / Codex / other AIs:** `git clone https://github.com/and3330/ANANCOOL.git`, open a terminal in `en/advanced/③ Files for your AI`, start `claude` or `codex`, and say: `Read AI-guide-me.md and walk me through it one step at a time.` Claude Code users should also see `Claude Code add-on/`.

Never paste API keys, passwords or verification codes into the chat.
