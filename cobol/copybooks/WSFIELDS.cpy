      ******************************************************************
      * Common Working Storage Fields
      * 共用工作區欄位
      * Used by: All COBOL programs for common variables
      ******************************************************************
       01  WS-COMMON-FIELDS.
           05  WS-RETURN-CODE      PIC 9(2) VALUE 0.
           05  WS-ERROR-MESSAGE    PIC X(200).
           05  WS-CURRENT-DATE.
               10  WS-CURR-YEAR    PIC 9(4).
               10  WS-CURR-MONTH   PIC 9(2).
               10  WS-CURR-DAY     PIC 9(2).
           05  WS-CURRENT-TIME.
               10  WS-CURR-HOUR    PIC 9(2).
               10  WS-CURR-MINUTE  PIC 9(2).
               10  WS-CURR-SECOND  PIC 9(2).

      ******************************************************************
      * Return Code Constants
      * 回傳碼常數
      ******************************************************************
       01  RETURN-CODE-VALUES.
           05  RC-SUCCESS          PIC 9(2) VALUE 0.
           05  RC-ERROR            PIC 9(2) VALUE 1.
           05  RC-NOT-FOUND        PIC 9(2) VALUE 2.
           05  RC-INVALID-INPUT    PIC 9(2) VALUE 3.
           05  RC-DB-ERROR         PIC 9(2) VALUE 4.

      ******************************************************************
      * Database Connection Fields
      * 資料庫連線欄位
      ******************************************************************
       01  WS-DB-FIELDS.
           05  WS-DB-URL           PIC X(200).
           05  WS-DB-USER          PIC X(50).
           05  WS-DB-PASSWORD      PIC X(50).
           05  WS-DB-CONNECTED     PIC X VALUE 'N'.

      ******************************************************************
      * Counter and Index Fields
      * 計數器與索引欄位
      ******************************************************************
       01  WS-COUNTERS.
           05  WS-RECORD-COUNT     PIC 9(5) VALUE 0.
           05  WS-INDEX            PIC 9(5) VALUE 0.
           05  WS-LOOP-COUNTER     PIC 9(5) VALUE 0.

      ******************************************************************
      * Temporary Work Fields
      * 暫存工作欄位
      ******************************************************************
       01  WS-TEMP-FIELDS.
           05  WS-TEMP-STRING      PIC X(500).
           05  WS-TEMP-NUMBER      PIC 9(10)V99.
           05  WS-TEMP-DATE        PIC X(26).
           05  WS-TEMP-FLAG        PIC X VALUE 'N'.

      ******************************************************************
      * JSON Input/Output Fields
      * JSON 輸入輸出欄位
      ******************************************************************
       01  WS-JSON-FIELDS.
           05  WS-JSON-INPUT       PIC X(5000).
           05  WS-JSON-OUTPUT      PIC X(5000).
           05  WS-JSON-BUFFER      PIC X(1000).
