       IDENTIFICATION DIVISION.
       PROGRAM-ID. TXNVAL01.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * High Amount Transaction Detection
      * 高額交易偵測
      * Purpose: Detect transactions exceeding threshold (50,000 NTD)
      * Input: JSON via stdin {"transactionId":123,"amount":65000,
      *        "cardId":1}
      * Output: JSON via stdout {"alertFlag":"Y","alertMessage":"...",
      *        "returnCode":0}
      * TODO: 學員挑戰 - 請實作 PROCEDURE DIVISION 底下的邏輯。
      ******************************************************************

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY WSFIELDS.
       COPY TXNREC.
       COPY ALERTREC.

       01  WS-HIGH-AMOUNT-THRESHOLD PIC 9(10)V99 VALUE 50000.00.
       01  WS-ALERT-TRIGGERED      PIC X VALUE 'N'.
       01  WS-ALERT-MESSAGE-TEXT   PIC X(500).
       01  WS-AMOUNT-DISPLAY       PIC Z,ZZZ,ZZ9.99.

       01  WS-TRANSACTION-ID       PIC 9(10) VALUE 0.
       01  WS-TRANSACTION-AMOUNT   PIC 9(10)V99 VALUE 0.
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
           PERFORM CHECK-HIGH-AMOUNT
           PERFORM CREATE-ALERT-IF-NEEDED
           PERFORM BUILD-JSON-OUTPUT
           PERFORM DISPLAY-OUTPUT
           PERFORM CLEANUP-VALIDATION
           STOP RUN.

       INIT-VALIDATION.
      *    TODO: 初始化 WS-RETURN-CODE-OUT、WS-ALERT-FLAG、
      *    WS-ALERT-TRIGGERED、WS-ALERT-MESSAGE-TEXT 等變數。

       READ-JSON-INPUT.
      *    TODO: ACCEPT WS-JSON-INPUT，並解析出 transactionId、
      *    amount、cardId 三個欄位到對應的 WS 變數。
      *    參考 cobol/programs/TXNQRY01.cbl 或 TXNQRY04.cbl 的
      *    UNSTRING 寫法。

       CHECK-HIGH-AMOUNT.
      *    TODO: 判斷 WS-TRANSACTION-AMOUNT 是否 >=
      *    WS-HIGH-AMOUNT-THRESHOLD（50,000）。若超過，將
      *    WS-ALERT-TRIGGERED 和 WS-ALERT-FLAG 設為 'Y'，並組出警示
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

       END PROGRAM TXNVAL01.
