       IDENTIFICATION DIVISION.
       PROGRAM-ID. ALERTMGR.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Alert Manager
      * 警示管理模組
      * Purpose: Manage transaction alerts (create, query, update)
      * Operations: CREATE, QUERY_ALL, QUERY_BY_ID, QUERY_BY_TXN,
      *             UPDATE_STATUS
      * Input: JSON via stdin, e.g. {"operation":"CREATE",
      *        "transactionId":123,"alertType":"HIGH_AMOUNT"}
      * Output: JSON via stdout
      * TODO: 學員挑戰 - 請實作 PROCEDURE DIVISION 底下的邏輯，讓五種
      * operation 都能對 transaction_alerts 表做出正確的操作。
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
       COPY ALERTREC.
       COPY TXNREC.
       COPY DBQRYWS.

       01  WS-QUOTE                PIC X VALUE "'".

       01  WS-OPERATION            PIC X(20).
       01  WS-JSON-OUTPUT-BUFFER   PIC X(50100).

       01  WS-ALERT-ID             PIC 9(10) VALUE 0.
       01  WS-ALERT-ID-DISP        PIC Z(9)9.
       01  WS-TXN-ID               PIC 9(10) VALUE 0.
       01  WS-TXN-ID-DISP          PIC Z(9)9.
       01  WS-ALERT-STATUS         PIC X(20).
       01  WS-ALERT-TYPE           PIC X(50).
       01  WS-SEVERITY             PIC X(20).
       01  WS-MESSAGE              PIC X(200).
       01  WS-NEW-ALERT-ID         PIC 9(10) VALUE 0.
       01  WS-NEW-ALERT-ID-DISP    PIC Z(9)9.
       01  WS-CHANGES              PIC 9(6) VALUE 0.

       01  WS-PARSE-JUNK           PIC X(5000).
       01  WS-PARSE-REMAINDER      PIC X(5000).
       01  WS-PARSE-VALUE          PIC X(30).
       01  WS-KEY-COUNT            PIC 9(3).

       PROCEDURE DIVISION.

       MAIN-LOGIC.
           PERFORM INIT-MANAGER
           PERFORM READ-JSON-INPUT

           EVALUATE WS-OPERATION
               WHEN 'CREATE'
                   PERFORM CREATE-ALERT
               WHEN 'QUERY_ALL'
                   PERFORM QUERY-ALL-ALERTS
               WHEN 'QUERY_BY_ID'
                   PERFORM QUERY-ALERT-BY-ID
               WHEN 'QUERY_BY_TXN'
                   PERFORM QUERY-ALERTS-BY-TRANSACTION
               WHEN 'UPDATE_STATUS'
                   PERFORM UPDATE-ALERT-STATUS
               WHEN OTHER
                   MOVE '{"status":"error"}' TO WS-JSON-OUTPUT-BUFFER
           END-EVALUATE

           DISPLAY WS-JSON-OUTPUT-BUFFER

           PERFORM CLEANUP-MANAGER
           STOP RUN.

       INIT-MANAGER.
      *    TODO: 初始化變數，並把 WS-QRY-TEMP-FILE 設成一個屬於這支
      *    程式的暫存檔路徑（例如 '/tmp/alertmgr_out.json'）。

       READ-JSON-INPUT.
      *    TODO: ACCEPT WS-JSON-INPUT，解析出 operation 欄位到
      *    WS-OPERATION。其餘欄位（alertId、transactionId、status、
      *    alertType）不一定每次都會出現在輸入 JSON 裡，所以每個都要
      *    先用 INSPECT ... TALLYING 確認欄位存在（WS-KEY-COUNT > 0）
      *    再解析，避免解析到不存在的欄位。

       COPY DBQRYPROC.

       CREATE-ALERT.
      *    TODO: 建立一筆新的警示記錄。
      *    - 依 WS-ALERT-TYPE 決定 WS-SEVERITY（例如 HIGH_AMOUNT /
      *      DUPLICATE_TXN 視為 HIGH，其餘視為 MEDIUM）
      *    - 組出警示訊息到 WS-MESSAGE
      *    - 組出 INSERT INTO transaction_alerts (...) 的 SQL 到
      *      WS-QRY-SQL，並用 SELECT last_insert_rowid() 取得新 ID
      *    - PERFORM RUN-SQLITE-QUERY 執行
      *    - 解析出新警示 ID，組出
      *      {"status":"success","message":"Alert created",
      *      "alertId":...,"transactionId":...} 放進
      *      WS-JSON-OUTPUT-BUFFER

       QUERY-ALL-ALERTS.
      *    TODO: 查詢 transaction_alerts 表全部資料，組出 SQL 到
      *    WS-QRY-SQL、PERFORM RUN-SQLITE-QUERY，再組出
      *    {"status":"success","data":[...],"count":N} 放進
      *    WS-JSON-OUTPUT-BUFFER（沒有資料時 data 應為 []、count 為 0）。

       QUERY-ALERT-BY-ID.
      *    TODO: 依 WS-ALERT-ID 查詢單筆警示。找不到時回傳
      *    {"status":"error","message":"Alert not found"}；找到時回傳
      *    {"status":"success","data":{...}}
      *    （可用 STRIP-JSON-ARRAY-BRACKETS 把單筆結果從陣列轉成物件）。

       QUERY-ALERTS-BY-TRANSACTION.
      *    TODO: 依 WS-TXN-ID 查詢該筆交易的所有警示，組出
      *    {"status":"success","data":[...],"count":N,
      *    "transactionId":...} 放進 WS-JSON-OUTPUT-BUFFER。

       UPDATE-ALERT-STATUS.
      *    TODO: 依 WS-ALERT-ID 把警示狀態更新為 WS-ALERT-STATUS。
      *    當新狀態是 RESOLVED 或 REVIEWED 時，順便把 resolved_at
      *    設為 CURRENT_TIMESTAMP。用 SELECT changes() 確認是否真的
      *    有更新到資料列；沒有的話（WS-CHANGES = 0）回傳
      *    {"status":"error","message":"Alert not found"}，
      *    有的話回傳
      *    {"status":"success","message":"Alert updated",
      *    "alertId":...,"newStatus":"..."}。

       CLEANUP-MANAGER.
      *    TODO: 收尾（可留空）。

       END PROGRAM ALERTMGR.
