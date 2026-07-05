******************************************************************
      * Transaction Alert Record Copybook
      * 交易警示記錄資料結構
      * Used by: Alert detection and management programs
      ******************************************************************
       01  ALERT-RECORD.
           05  ALERT-ID            PIC 9(10).
           05  ALERT-TXN-ID        PIC 9(10).
           05  ALERT-TYPE          PIC X(50).
           05  ALERT-SEVERITY      PIC X(20).
           05  ALERT-MESSAGE       PIC X(500).
           05  ALERT-STATUS        PIC X(20).
           05  ALERT-CREATED-AT    PIC X(26).
           05  ALERT-RESOLVED-AT   PIC X(26).

      ******************************************************************
      * Alert Input Parameters
      * 警示查詢輸入參數
      ******************************************************************
       01  ALERT-INPUT-PARAMS.
           05  ALERT-PARAM-ID      PIC 9(10).
           05  ALERT-PARAM-TXN-ID  PIC 9(10).
           05  ALERT-PARAM-TYPE    PIC X(50).
           05  ALERT-PARAM-STATUS  PIC X(20).
