       IDENTIFICATION DIVISION.
       PROGRAM-ID. TXNVAL03.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Duplicate Transaction Detection
      * 重複交易偵測
      * Purpose: Detect duplicate transactions (same amount, merchant
      *          within 5 minutes)
      * Input: JSON via stdin {"cardId":1,"merchantId":5,"amount":250,
      *        "transactionId":123}
      * Output: JSON via stdout {"alertFlag":"Y","alertMessage":"...",
      *        "returnCode":0}
      * Must query the real SQLite database for other transactions
      * with the same card/merchant/amount in the time window - same
      * COPY DBQRYPROC pattern as cobol/programs/TXNQRY04.cbl.
      * TODO: 學員挑戰 - 請實作 PROCEDURE DIVISION 底下的邏輯。
      ******************************************************************

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           COPY DBQRYENV.

       DATA DIVISION.
       FILE SECTION.
       COPY DBQRYFD.

       WORKING-STORAGE SECTION.
       COPY WSFIELDS.
       COPY TXNREC.
       COPY ALERTREC.
       COPY DBQRYWS.

       01  WS-TIME-WINDOW-MINUTES  PIC 9(3) VALUE 5.
       01  WS-WINDOW-MINUTES-DISP  PIC Z99.
       01  WS-DUPLICATE-COUNT      PIC 9(5) VALUE 0.
       01  WS-ALERT-TRIGGERED      PIC X VALUE 'N'.
       01  WS-ALERT-MESSAGE-TEXT   PIC X(500).
       01  WS-AMOUNT-DISPLAY       PIC Z,ZZZ,ZZ9.99.
       01  WS-AMOUNT-SQL-DISP      PIC Z(9)9.99.

       01  WS-CARD-ID              PIC 9(10) VALUE 0.
       01  WS-CARD-ID-DISP         PIC Z(9)9.
       01  WS-MERCHANT-ID          PIC 9(10) VALUE 0.
       01  WS-MERCHANT-ID-DISP     PIC Z(9)9.
       01  WS-CURRENT-TXN-ID       PIC 9(10) VALUE 0.
       01  WS-CURRENT-TXN-ID-DISP  PIC Z(9)9.
       01  WS-AMOUNT               PIC 9(10)V99 VALUE 0.
       01  WS-ALERT-FLAG           PIC X VALUE 'N'.
       01  WS-RETURN-CODE-OUT      PIC 9(2) VALUE 0.
       01  WS-RETURN-CODE-DISP     PIC Z9.
       01  WS-JSON-OUTPUT-BUFFER   PIC X(1000).

       01  WS-PARSE-JUNK           PIC X(5000).
       01  WS-PARSE-REMAINDER      PIC X(5000).
       01  WS-PARSE-VALUE          PIC X(30).

       PROCEDURE DIVISION.

       MAIN-LOGIC.
           PERFORM INIT-VALIDATION
           PERFORM READ-JSON-INPUT
           PERFORM BUILD-QUERY
           PERFORM RUN-SQLITE-QUERY
           PERFORM PARSE-QUERY-RESULT
           PERFORM EVALUATE-DUPLICATES
           PERFORM CREATE-ALERT-IF-NEEDED
           PERFORM BUILD-JSON-OUTPUT
           PERFORM DISPLAY-OUTPUT
           PERFORM CLEANUP-VALIDATION
           STOP RUN.

       INIT-VALIDATION.
      *    TODO: 初始化變數，並把 WS-QRY-TEMP-FILE 設成一個屬於這支
      *    程式的暫存檔路徑（例如 '/tmp/txnval03_out.json'）。

       READ-JSON-INPUT.
      *    TODO: ACCEPT WS-JSON-INPUT，解析出 cardId、merchantId、
      *    amount、transactionId 四個欄位。
      *    參考 cobol/programs/TXNQRY01.cbl 的 UNSTRING 寫法。

       BUILD-QUERY.
      *    TODO: 組出 SQL，查詢是否有同一張卡、同一個商店、同樣金額、
      *    且不是自己（id != transactionId）、交易時間在過去
      *    WS-TIME-WINDOW-MINUTES 分鐘內的其他交易，存進 WS-QRY-SQL。
      *    可以用 sqlite 的 datetime('now','-N minutes') 做時間篩選。
      *    參考 cobol/programs/TXNQRY04.cbl。

       COPY DBQRYPROC.

       PARSE-QUERY-RESULT.
      *    TODO: 從查詢結果解析出符合條件的交易筆數，存進
      *    WS-DUPLICATE-COUNT（可先 PERFORM STRIP-JSON-ARRAY-BRACKETS
      *    再用 UNSTRING）。

       EVALUATE-DUPLICATES.
      *    TODO: 若 WS-DUPLICATE-COUNT > 0，設定 WS-ALERT-TRIGGERED /
      *    WS-ALERT-FLAG 為 'Y'，並組出警示訊息到
      *    WS-ALERT-MESSAGE-TEXT。

       CREATE-ALERT-IF-NEEDED.
      *    TODO: 若 WS-ALERT-TRIGGERED = 'Y'，觸發警示建立。警示的
      *    實際寫入交由 ALERTMGR.cbl 的 CREATE 操作處理，這裡只需要
      *    回報驗證結果。

       BUILD-JSON-OUTPUT.
      *    TODO: 組出 {"alertFlag":"...","alertMessage":"...",
      *    "returnCode":0} 放進 WS-JSON-OUTPUT-BUFFER。

       DISPLAY-OUTPUT.
      *    TODO: DISPLAY WS-JSON-OUTPUT-BUFFER。

       CLEANUP-VALIDATION.
      *    TODO: 收尾（可留空）。

       END PROGRAM TXNVAL03.
