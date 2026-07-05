       IDENTIFICATION DIVISION.
       PROGRAM-ID. TXNVAL02.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Frequent Transaction Detection
      * 頻繁交易偵測
      * Purpose: Detect if card has >5 transactions in 1 hour
      * Input: JSON via stdin {"cardId":1,"transactionId":123}
      * Output: JSON via stdout {"alertFlag":"Y","alertMessage":"...",
      *        "returnCode":0}
      * Must query the real SQLite database for the transaction count
      * in the last hour - same COPY DBQRYPROC pattern as
      * cobol/programs/TXNQRY04.cbl. Do not fake the count.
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

       01  WS-FREQUENT-THRESHOLD   PIC 9(2) VALUE 5.
       01  WS-TIME-WINDOW-HOURS    PIC 9(2) VALUE 1.
       01  WS-WINDOW-HOURS-DISP    PIC Z9.
       01  WS-TRANSACTION-COUNT    PIC 9(5) VALUE 0.
       01  WS-ALERT-TRIGGERED      PIC X VALUE 'N'.
       01  WS-ALERT-MESSAGE-TEXT   PIC X(500).

       01  WS-CARD-ID              PIC 9(10) VALUE 0.
       01  WS-CARD-ID-DISP         PIC Z(9)9.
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
           PERFORM CHECK-FREQUENCY
           PERFORM CREATE-ALERT-IF-NEEDED
           PERFORM BUILD-JSON-OUTPUT
           PERFORM DISPLAY-OUTPUT
           PERFORM CLEANUP-VALIDATION
           STOP RUN.

       INIT-VALIDATION.
      *    TODO: 初始化變數，並把 WS-QRY-TEMP-FILE 設成一個屬於這支
      *    程式的暫存檔路徑（例如 '/tmp/txnval02_out.json'）。

       READ-JSON-INPUT.
      *    TODO: ACCEPT WS-JSON-INPUT，解析出 cardId 到 WS-CARD-ID。
      *    參考 cobol/programs/TXNQRY01.cbl 的 UNSTRING 寫法。

       BUILD-QUERY.
      *    TODO: 組出 SQL，計算這張卡在過去 WS-TIME-WINDOW-HOURS
      *    小時內的交易筆數，存進 WS-QRY-SQL。可以用 sqlite 的
      *    datetime('now','-N hours') 做時間篩選，不用在 COBOL 裡
      *    自己算時間差。參考 cobol/programs/TXNQRY04.cbl。

       COPY DBQRYPROC.

       PARSE-QUERY-RESULT.
      *    TODO: 從 WS-QRY-JSON-BUFFER / WS-QRY-JSON-OBJECT 解析出
      *    查詢到的交易筆數，存進 WS-TRANSACTION-COUNT
      *    （可先 PERFORM STRIP-JSON-ARRAY-BRACKETS 再用 UNSTRING）。

       CHECK-FREQUENCY.
      *    TODO: 判斷 WS-TRANSACTION-COUNT 是否 >
      *    WS-FREQUENT-THRESHOLD（5 筆）。若超過，設定
      *    WS-ALERT-TRIGGERED / WS-ALERT-FLAG 為 'Y'，並組出警示
      *    訊息到 WS-ALERT-MESSAGE-TEXT。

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

       END PROGRAM TXNVAL02.
