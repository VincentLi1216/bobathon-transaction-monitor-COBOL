       IDENTIFICATION DIVISION.
       PROGRAM-ID. TXNSTAT.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Transaction Statistics
      * 交易統計
      * Purpose: Calculate transaction statistics
      * Output: JSON object with statistics (count, total, avg, etc.)
      * TODO: 學員挑戰 - 請實作 PROCEDURE DIVISION 底下的邏輯。
      * 參考 cobol/programs/TXNQRY01.cbl 和 TXNQRY04.cbl 的
      * DBQRYPROC 用法。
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

       01  WS-JSON-OUTPUT-BUFFER   PIC X(2000).

       PROCEDURE DIVISION.

       MAIN-LOGIC.
           PERFORM INIT-PROGRAM
           PERFORM BUILD-QUERY
           PERFORM RUN-SQLITE-QUERY
           PERFORM BUILD-JSON-OUTPUT
           PERFORM DISPLAY-OUTPUT
           PERFORM CLEANUP-PROGRAM
           STOP RUN.

       INIT-PROGRAM.
      *    TODO: 把 WS-QRY-TEMP-FILE 設成一個屬於這支程式的暫存檔
      *    路徑（例如 '/tmp/txnstat_out.json'）。

       BUILD-QUERY.
      *    TODO: 組出統計用的 SQL，存進 WS-QRY-SQL，至少要能算出
      *    總筆數（totalTransactions）、各狀態筆數（approvedCount /
      *    declinedCount / pendingCount）、總金額（totalAmount）、
      *    平均金額（averageAmount）、最大/最小金額（maxAmount /
      *    minAmount）。可以用 SUM(CASE WHEN status='...' THEN 1
      *    ELSE 0 END) 算各狀態筆數。

       COPY DBQRYPROC.

       BUILD-JSON-OUTPUT.
      *    TODO: 若 WS-QRY-ROW-COUNT = 0，回傳
      *    {"status":"error","message":"No data available"}；否則用
      *    STRIP-JSON-ARRAY-BRACKETS 把結果轉成物件，組出
      *    {"status":"success","data":{...}} 放進 WS-JSON-OUTPUT-BUFFER。

       DISPLAY-OUTPUT.
      *    TODO: DISPLAY WS-JSON-OUTPUT-BUFFER。

       CLEANUP-PROGRAM.
      *    TODO: 收尾（可留空）。

       END PROGRAM TXNSTAT.
