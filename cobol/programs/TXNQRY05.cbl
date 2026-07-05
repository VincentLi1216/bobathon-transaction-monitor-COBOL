       IDENTIFICATION DIVISION.
       PROGRAM-ID. TXNQRY05.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Query High Amount Transactions
      * 查詢高額交易
      * Purpose: Retrieve transactions above specified threshold
      * Input: JSON via stdin {"threshold":50000}
      * Output: JSON array of high amount transactions
      * TODO: 學員挑戰 - 請實作 PROCEDURE DIVISION 底下的邏輯。
      * 參考 cobol/programs/TXNQRY01.cbl（無參數查全部）和
      * TXNQRY04.cbl（有參數查詢）的 DBQRYPROC 用法。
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
       COPY DBQRYWS.

       01  WS-INPUT-THRESHOLD      PIC 9(10)V99 VALUE 50000.00.
       01  WS-THRESHOLD-DISP       PIC Z(8)9.99.
       01  WS-JSON-OUTPUT-BUFFER   PIC X(50100).

       01  WS-PARSE-JUNK           PIC X(5000).
       01  WS-PARSE-REMAINDER      PIC X(5000).
       01  WS-PARSE-VALUE          PIC X(30).

       PROCEDURE DIVISION.

       MAIN-LOGIC.
           PERFORM INIT-PROGRAM
           PERFORM READ-INPUT-PARAMS
           PERFORM BUILD-QUERY
           PERFORM RUN-SQLITE-QUERY
           PERFORM BUILD-JSON-OUTPUT
           PERFORM DISPLAY-OUTPUT
           PERFORM CLEANUP-PROGRAM
           STOP RUN.

       INIT-PROGRAM.
      *    TODO: 把 WS-QRY-TEMP-FILE 設成一個屬於這支程式的暫存檔
      *    路徑（例如 '/tmp/txnqry05_out.json'）。

       READ-INPUT-PARAMS.
      *    TODO: ACCEPT WS-JSON-INPUT，解析出 threshold 到
      *    WS-INPUT-THRESHOLD（若輸入沒帶這個欄位，可保留預設值
      *    50000.00）。

       BUILD-QUERY.
      *    TODO: 組出查詢金額 >= WS-INPUT-THRESHOLD 的交易 SQL
      *    （依 amount 由高到低排序），存進 WS-QRY-SQL。輸出欄位需
      *    對應前端需要的命名：id、cardId、merchantId、amount、
      *    status、transactionTime、description。

       COPY DBQRYPROC.

       BUILD-JSON-OUTPUT.
      *    TODO: 組出 {"status":"success","data":[...],"count":N,
      *    "threshold":...} 放進 WS-JSON-OUTPUT-BUFFER（沒有資料時
      *    data 應為 []、count 為 0）。

       DISPLAY-OUTPUT.
      *    TODO: DISPLAY WS-JSON-OUTPUT-BUFFER。

       CLEANUP-PROGRAM.
      *    TODO: 收尾（可留空）。

       END PROGRAM TXNQRY05.
