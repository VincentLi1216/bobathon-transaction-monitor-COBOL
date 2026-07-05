       IDENTIFICATION DIVISION.
       PROGRAM-ID. TXNQRY02.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Query Transaction by ID
      * 根據ID查詢單筆交易
      * Purpose: Retrieve a single transaction by its ID
      * Input: JSON via stdin {"id":123}
      * Output: JSON object with transaction details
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
       COPY CARDREC.
       COPY MERCHREC.
       COPY DBQRYWS.

       01  WS-INPUT-TXN-ID         PIC 9(10) VALUE 0.
       01  WS-ID-DISP              PIC Z(9)9.
       01  WS-JSON-OUTPUT-BUFFER   PIC X(2000).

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
      *    路徑（例如 '/tmp/txnqry02_out.json'）。

       READ-INPUT-PARAMS.
      *    TODO: ACCEPT WS-JSON-INPUT，解析出 id 到 WS-INPUT-TXN-ID。

       BUILD-QUERY.
      *    TODO: 組出查詢單筆交易的 SQL（WHERE id = ...），存進
      *    WS-QRY-SQL。輸出欄位需對應前端需要的命名：id、cardId、
      *    merchantId、amount、status、transactionTime、description。

       COPY DBQRYPROC.

       BUILD-JSON-OUTPUT.
      *    TODO: 若 WS-QRY-ROW-COUNT = 0，回傳
      *    {"status":"error","message":"Transaction not found"}；
      *    否則用 STRIP-JSON-ARRAY-BRACKETS 把單筆結果轉成物件，組出
      *    {"status":"success","data":{...}} 放進 WS-JSON-OUTPUT-BUFFER。

       DISPLAY-OUTPUT.
      *    TODO: DISPLAY WS-JSON-OUTPUT-BUFFER。

       CLEANUP-PROGRAM.
      *    TODO: 收尾（可留空）。

       END PROGRAM TXNQRY02.
