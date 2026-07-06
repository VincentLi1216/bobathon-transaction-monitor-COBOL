# 信用卡交易監控系統 - COBOL 版本

> **IBM Bob Workshop - 土地銀行 Bobathon 專案**

一個信用卡交易監控系統：COBOL 負責交易驗證的核心業務邏輯，Node.js 是薄薄一層 API，前端是純 HTML/CSS/JS。這次活動的任務，就是用 IBM Bob 把 COBOL 那一層裡還沒寫的業務邏輯補完。

---

## 專案摘要

**這是什麼**：REST API 呼叫編譯好的 COBOL 執行檔，COBOL 再用 shell 出去呼叫 `sqlite3` CLI 查詢/寫入同一個 SQLite 檔案資料庫。所有跨程序溝通都是 **JSON 字串**：Node.js 把 JSON 字串當 stdin 餵給 COBOL 執行檔，COBOL 把 JSON 字串印到 stdout，Node.js 再解析回傳給前端。

**資料流**：
```
瀏覽器 (frontend/)
   │  HTTP
   ▼
Node.js Express API (api-layer/server.js)
   │  spawn 子行程，stdin/stdout 傳 JSON
   ▼
COBOL 執行檔 (cobol/build/bin/*.cbl 編譯後的二進位)
   │  CALL 'SYSTEM' 執行 shell 指令
   ▼
sqlite3 CLI  →  database/uitc_db.sqlite3（單一檔案資料庫）
```

**這裡沒有 H2、沒有 JDBC、沒有 Java**。早期規劃曾考慮過 H2，但實際落地時改用了 SQLite——因為 GnuCOBOL 編譯出來的是原生執行檔，而 H2 只有 JDBC 介面（純 Java），COBOL 執行檔根本連不上去；SQLite 有現成的 CLI 可以直接 shell out 呼叫，才是真的能動的方案。

**COBOL 如何查資料庫（重要 pattern）**：一支程式只要 `COPY DBQRYENV.` / `COPY DBQRYFD.` / `COPY DBQRYWS.` 三個 copybook，把 SQL 字串組進 `WS-QRY-SQL`，再 `COPY DBQRYPROC.`（這是一段可以直接貼進 `PROCEDURE DIVISION` 的共用段落，會呼叫 `sqlite3 -json` 並把結果讀進 `WS-QRY-JSON-BUFFER`／`WS-QRY-ROW-COUNT`）。完整範例看 `cobol/programs/TXNQRY01.cbl`（無參數，查全部）和 `TXNQRY04.cbl`（有參數、有時間運算）。

**目前哪些檔案需要被補齊**：`cobol/modules/` 底下的 4 支驗證模組、加上 `cobol/programs/` 裡標成「學員挑戰區」的 4 支查詢/統計程式，共 8 支（完整清單見下方「🎓 學員挑戰」）。留著當參考架構、不用動的是 `TXNQRY01.cbl`、`TXNQRY04.cbl`（查詢程式寫法）與 `cobol/utils/LOGGER.cbl`、`DATEUTIL.cbl`（工具模組寫法）。`cobol/utils/DBCONN.cbl` 和 `DBUTIL.cbl` 是還沒串接真實查詢的舊版模擬程式碼，**不要**照抄它們的模式，改照 `DBQRYPROC.cpy` 的 sqlite3 pattern 做。

---

## 🏗️ 系統架構

```
前端 (HTML/CSS/JavaScript)
    ↓ HTTP REST API
Node.js API 層 (Express, api-layer/)
    ↓ spawn 子行程 + stdin/stdout JSON
COBOL 程式層 (GnuCOBOL 編譯, cobol/)
    ↓ CALL 'SYSTEM' 呼叫 sqlite3 CLI
SQLite 檔案資料庫 (database/uitc_db.sqlite3)
```

## 📋 功能特色

### 已完成功能（參考範例，不用動）
- ✅ 交易查詢：全部 `TXNQRY01` / 最近 N 小時 `TXNQRY04`
- ✅ 共用查詢 pattern：`cobol/copybooks/DBQRYENV.cpy`、`DBQRYFD.cpy`、`DBQRYWS.cpy`、`DBQRYPROC.cpy`
- ✅ 前端頁面、Node.js API 路由、COBOL 橋接器（`api-layer/services/cobol-bridge.js`）

### 🎯 學員挑戰區（需要補齊，共 8 支）
- `cobol/modules/TXNVAL01.cbl` - 高額交易偵測
- `cobol/modules/TXNVAL02.cbl` - 頻繁交易偵測（需真的查 SQLite，1 小時內 > 5 筆）
- `cobol/modules/TXNVAL03.cbl` - 重複交易偵測（需真的查 SQLite，5 分鐘內同卡同商店同金額）
- `cobol/modules/ALERTMGR.cbl` - 警示管理（CREATE / QUERY_ALL / QUERY_BY_ID / QUERY_BY_TXN / UPDATE_STATUS）
- `cobol/programs/TXNQRY02.cbl` - 依 ID 查詢單筆交易
- `cobol/programs/TXNQRY03.cbl` - 依信用卡 ID 查詢交易
- `cobol/programs/TXNQRY05.cbl` - 查詢高額交易
- `cobol/programs/TXNSTAT.cbl` - 交易統計

---

## 🚀 快速開始

### 系統需求

- **GnuCOBOL**: 3.x 或以上（提供 `cobc` 編譯器）
- **Node.js**: v18 或以上
- **sqlite3 CLI**: 命令列工具（COBOL 執行檔在跑的時候會直接呼叫這個指令，不是只有安裝資料庫檔案就好）
- 一個 **POSIX shell**（bash）——這點在 Windows 上特別重要，見下方「🪟 Windows 學員注意事項」

> 這個專案**不需要** Java / JDK，也不需要另外啟動任何資料庫伺服器：SQLite 就是一個檔案，`database/uitc_db.sqlite3`。

### macOS

```bash
brew install gnucobol node sqlite
```

### Ubuntu / Debian（含 WSL2 內的 Ubuntu）

```bash
sudo apt-get update
sudo apt-get install gnucobol sqlite3
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
```

### 🪟 Windows 學員注意事項

**強烈建議安裝 WSL2 + Ubuntu，全程在 WSL 裡操作**（不要在原生 Windows cmd / PowerShell 裡跑）。原因：COBOL 程式內部（`cobol/copybooks/DBQRYPROC.cpy`）用 `CALL 'SYSTEM'` 執行 shell 指令去呼叫 `sqlite3`，指令裡用了 `2>/dev/null`、`rm -f` 這種 Unix shell 語法。在原生 Windows 上執行，這些指令會直接失敗或产生錯誤的行為——**不是換個安裝方式就能解決，是整個 shell 語意不一樣**。WSL2 提供的是真正的 Linux 環境，這些指令跟 macOS/Linux 學員完全一樣能動。

**安裝步驟**：
1. 開 PowerShell（系統管理員），執行 `wsl --install`，重開機。
2. 開啟「Ubuntu」應用程式，設定好使用者帳號密碼。
3. 之後每次都從 Ubuntu 這個終端機視窗操作，照上面「Ubuntu / Debian」的指令安裝 GnuCOBOL / sqlite3 / Node.js。
4. **把專案資料夾複製一份到 WSL 的家目錄下（例如 `~/transaction-monitor`），不要留在 `/mnt/c/...` 下操作**。放在 Windows 磁碟（`/mnt/c/...`）會讓檔案 I/O 慢很多，`npm install` 跟 COBOL 編譯速度會有感差別。
5. 瀏覽器可以留在 Windows 端開，直接連 `http://localhost:8000` 就好（新版 WSL2 有內建的 localhost 轉發，不需要額外設定）。

如果你已經有其他 Windows 上的 GnuCOBOL 安裝方式（例如 MinGW 版），且知道怎麼讓 `CALL 'SYSTEM'` 呼叫到相容 Unix 語法的 shell，也可以用，但這條路沒有在這個專案裡測過，遇到問題請優先切換到 WSL2。

### 初始化資料庫

```bash
sqlite3 database/uitc_db.sqlite3 < database/schema.sql
sqlite3 database/uitc_db.sqlite3 < database/mock-data.sql
```

### 編譯 COBOL 程式

`cobol/utils/` 底下是共用模組（用 `-m` 編成可被 `CALL` 的模組）；`cobol/programs/` 和 `cobol/modules/` 底下是 Node.js 直接 spawn 執行的獨立程式（用 `-x` 編成執行檔）：

```bash
mkdir -p cobol/build/bin
for f in cobol/utils/*.cbl; do
  cobc -m -I cobol/copybooks -o "cobol/build/bin/$(basename "$f" .cbl)" "$f"
done
for f in cobol/programs/*.cbl cobol/modules/*.cbl; do
  cobc -x -I cobol/copybooks -o "cobol/build/bin/$(basename "$f" .cbl)" "$f"
done
```

改完某一支程式後，只要重新編譯那一支即可（範例見下方「🎓 學員挑戰」章節）。

### ⚠️ 編輯 .cbl / .cpy 時務必注意：固定格式（fixed-format）的欄位規則

這個專案的 COBOL 原始碼都是 **fixed-format**（不是 free-format）。這代表每一行有嚴格的欄位規定，用編輯器或 AI 工具修改程式碼時很容易在不知不覺間破壞它，而且編譯器噴出來的錯誤訊息常常完全看不出真正原因、會誤導去查邏輯錯誤。改 COBOL 檔案前後，請注意：

1. **每一行程式碼要從第 8 欄開始**（第 1-6 欄是序號區、第 7 欄是指示區，通常保留空白）。如果任何一行（尤其是檔案第 1 行 `IDENTIFICATION DIVISION.`）開頭的空白被刪掉、變成從第 1 欄開始，GnuCOBOL 會把整個檔案誤判成 free-format，接著解析 fixed-format 的 copybook 時就會整個炸開，跑出一長串看起來像是嚴重語法錯誤、但其實只是「縮排被刪掉」的錯誤訊息。
   - 檢查方式：`head -1 檔案.cbl | cat -A`（或直接目視），確認開頭有跟其他行一致的空白縮排。
2. **每一行不能超過第 72 欄**（第 73-80 欄是被忽略的識別區）。如果編輯時把字串常值（literal）或陳述式改長，導致整行超過 72 欄，超過的字元（常常是字串結尾的引號、或該行句尾的句點）會被靜靜地截斷，導致完全不相關的錯誤，例如 `continuation character expected`，或編譯器指著「下一行」說某個段落名稱 `is not defined`。
   - 檢查方式：`awk '{ if (length($0) > 72) print NR": "length($0) }' 檔案.cbl`，找出超過 72 欄的行。

**除錯順序建議**：改完 `.cbl`/`.cpy` 之後編譯失敗，**先跑上面兩個檢查指令排除欄位問題**，再去懷疑邏輯寫錯。編譯器回報的錯誤位置/訊息在欄位被破壞的情況下經常是誤導性的（指向的行號、缺少定義的段落名稱都不是真正壞掉的地方）。

### 安裝依賴並啟動 API

```bash
cd api-layer
npm install
cp .env.example .env    # 若尚未建立過 .env
npm start
```

伺服器預設會在 **port 8000** 啟動（`api-layer/.env` 裡的 `PORT=8000`）：
- **前端介面**: http://localhost:8000
- **API 端點**: http://localhost:8000/api
- **健康檢查**: http://localhost:8000/health

---

## 📂 專案結構

```
transaction-monitor/
├── frontend/              # 前端 (HTML/CSS/JS，保持不變)
├── api-layer/             # Node.js API 層 (保持不變)
│   ├── server.js          # Express 伺服器
│   ├── routes/            # API 路由 (transactions/cards/merchants/alerts/admin)
│   ├── services/          # cobol-bridge.js：spawn COBOL 執行檔並轉譯 JSON
│   └── config/            # 環境設定
├── cobol/                 # COBOL 程式層
│   ├── copybooks/         # 資料結構 + 共用 SQLite 查詢 pattern (DBQRY*.cpy)
│   ├── programs/          # 查詢程式：TXNQRY01/04 已完成，02/03/05/TXNSTAT 待補
│   ├── modules/           # 業務邏輯：TXNVAL01/02/03、ALERTMGR 待補 ⚠️
│   ├── utils/             # LOGGER/DATEUTIL 已完成；DBCONN/DBUTIL 是舊模擬碼，勿參考
│   └── build/bin/         # 編譯後執行檔（自己編譯產生，見下方「編譯 COBOL 程式」）
└── database/
    ├── schema.sql         # SQLite 資料表結構
    ├── mock-data.sql      # 測試資料
    └── uitc_db.sqlite3    # 實際資料庫檔案（初始化後產生）
```

---

## 🎓 學員挑戰

下表列出的 8 支檔案，`PROCEDURE DIVISION` 裡的每個段落都只留著 `*> TODO` 註解和一個空殼——`IDENTIFICATION DIVISION` 的規格說明還在，`DATA DIVISION`（copybook、working-storage 欄位）也還在，但實際的判斷邏輯、SQL 組字串、JSON 組裝全部要你自己補上。這 8 支目前都能直接編譯、執行（不會報錯，只是不會輸出正確結果），可以先編譯跑跑看，確認環境沒問題，再開始動手改。

### 任務清單與 I/O 規格

所有程式都是「從 stdin 讀一個 JSON 字串（如果需要輸入），往 stdout 印一個 JSON 字串」。可以參考 `cobol/programs/TXNQRY01.cbl`（無參數，查全部）和 `TXNQRY04.cbl`（有參數、需要組 SQL 和解析結果）這兩支保留下來的完整範例，學怎麼寫 JSON 輸入解析（`UNSTRING`）、怎麼透過 `COPY DBQRYPROC` 呼叫 sqlite3、怎麼組輸出 JSON。

| 檔案 | 輸入 (stdin JSON) | 輸出 (stdout JSON) | 需求 |
|---|---|---|---|
| `cobol/modules/TXNVAL01.cbl` | `{"transactionId":123,"amount":65000,"cardId":1}` | `{"alertFlag":"Y","alertMessage":"...","returnCode":0}` | 金額 ≥ 50,000 觸發警示；警示的實際寫入交由 `ALERTMGR.cbl` 的 `CREATE` 操作處理，這裡只需要回報驗證結果 |
| `cobol/modules/TXNVAL02.cbl` | `{"cardId":1,"transactionId":123}` | `{"alertFlag":"Y","alertMessage":"...","returnCode":0}` | 查該卡片過去 1 小時內交易數，> 5 筆觸發警示；需真的查 SQLite（`COPY DBQRYPROC` pattern），不可用假資料模擬 |
| `cobol/modules/TXNVAL03.cbl` | `{"cardId":1,"merchantId":5,"amount":250,"transactionId":123}` | `{"alertFlag":"Y","alertMessage":"...","returnCode":0}` | 查是否有同卡、同商店、同金額、且交易時間相差 5 分鐘內的其他交易；需真的查 SQLite |
| `cobol/modules/ALERTMGR.cbl` | 例如 `{"operation":"CREATE","transactionId":123,"alertType":"HIGH_AMOUNT"}` | 依 operation 而定的 JSON | 支援 `CREATE` / `QUERY_ALL` / `QUERY_BY_ID` / `QUERY_BY_TXN` / `UPDATE_STATUS` 五種操作，對應 `transaction_alerts` 表的建立、查詢、狀態更新 |
| `cobol/programs/TXNQRY02.cbl` | `{"id":123}` | 找到：`{"status":"success","data":{...}}`；找不到：`{"status":"error","message":"Transaction not found"}` | 依 ID 查單筆交易 |
| `cobol/programs/TXNQRY03.cbl` | `{"cardId":1}` | `{"status":"success","data":[...],"count":N}` | 查該卡片的所有交易 |
| `cobol/programs/TXNQRY05.cbl` | `{"threshold":50000}` | `{"status":"success","data":[...],"count":N}` | 查金額 ≥ threshold 的交易 |
| `cobol/programs/TXNSTAT.cbl` | 無 | `{"status":"success","count":N,"totalAmount":...,"avgAmount":...,...}` | 交易統計（總數、總金額、平均金額等） |

### API 怎麼呼叫到這些程式

前端 → `POST /api/transactions/:id/validate`（body: `{cardId, merchantId, amount}`）這支 API 會依序呼叫 `TXNVAL01` → `TXNVAL02` → `TXNVAL03`，把三個結果彙整回傳，`alertsTriggered` 是觸發警示的數量。其餘查詢類 API 對應關係：

| API | 呼叫的 COBOL 程式 |
|---|---|
| `GET /api/transactions` | `TXNQRY01`（取全部後在 Node 端依 query string 過濾） |
| `GET /api/transactions/:id` | `TXNQRY02` |
| `GET /api/transactions/card/:cardId` | `TXNQRY03` |
| `GET /api/transactions/recent?hours=` | `TXNQRY04` |
| `GET /api/transactions/high-amount?threshold=` | `TXNQRY05` |
| `GET /api/transactions/statistics` | `TXNSTAT` |
| `POST /api/transactions/:id/validate` | `TXNVAL01` + `TXNVAL02` + `TXNVAL03` |

### 驗證你的實作

不限定測試框架，自己設計驗證邏輯確認輸出正確即可。建議至少涵蓋邊界情況（金額剛好等於門檻、交易剛好落在時間窗口邊界上），不要只測「正常」輸入。可以用 shell script、Python、Node.js 等任何熟悉的工具寫驗證邏輯，重點是能證明程式在各種情境下都回傳正確結果。

編譯單一程式（改完程式碼後）：
```bash
cobc -x -I cobol/copybooks -o cobol/build/bin/TXNVAL01 cobol/modules/TXNVAL01.cbl
```

直接跑執行檔測試（模擬 API 會傳進去的 stdin）：
```bash
echo '{"transactionId":123,"amount":65000,"cardId":1}' | ./cobol/build/bin/TXNVAL01
```

---

## 🧪 測試資料

`database/mock-data.sql` 是測試資料，跟著「初始化資料庫」步驟一起載入。實際筆數以該檔案內容為準。

## 🔍 除錯技巧

```bash
tail -f logs/combined.log      # API 日誌
tail -f logs/application.log   # COBOL 日誌 (若有寫入)
```

**常見問題**：

- **編譯失敗**：確認 `cobc --version` 能跑、copybook 路徑（`-I cobol/copybooks`）正確、看完整錯誤訊息。**如果錯誤訊息看起來像整個檔案的語法都壞掉（例如 `free format detected`、大量 `invalid symbol`、`continuation character expected`、或指著某一行說一個明明存在的段落名稱 `is not defined`），先去查「編譯 COBOL 程式」章節裡的固定格式欄位規則，很可能是縮排或行長被改壞，不是邏輯錯誤。**
- **API 呼叫 COBOL 沒反應 / 回傳錯誤**：確認執行檔已編譯在 `cobol/build/bin/`、有執行權限、直接用上面「直接跑執行檔測試」的方式單獨測那支程式，排除是 COBOL 問題還是 API 串接問題。
- **COBOL 程式回傳空結果或查詢失敗**：確認 `sqlite3` 指令在 PATH 裡（`which sqlite3` / `sqlite3 --version`），以及 `database/uitc_db.sqlite3` 存在（跑過上面「初始化資料庫」步驟）。
- **Windows 上一堆奇怪的錯誤**：先確認你是在 WSL2 的 Ubuntu 終端機裡操作，而不是 cmd / PowerShell / Git Bash——這個專案的 shell 相依性只在 WSL2 裡驗證過。

## 🛠️ 技術棧

- **前端**：HTML5 / CSS3 / JavaScript (ES6+)
- **API 層**：Node.js v18+、Express、Winston（日誌）
- **COBOL 層**：GnuCOBOL 3.x，透過 stdin/stdout 傳遞 JSON，透過 `CALL 'SYSTEM'` 呼叫 `sqlite3` CLI
- **資料庫**：SQLite（單一檔案 `database/uitc_db.sqlite3`）

---

**準備好開始挑戰了嗎？裝好環境，開啟 Bob，開始吧！** 🚀
