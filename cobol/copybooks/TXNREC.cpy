      ******************************************************************
      * Transaction Record Copybook
      * 交易記錄資料結構
      * Used by: All transaction-related COBOL programs
      ******************************************************************
       01  TRANSACTION-RECORD.
           05  TXN-ID              PIC 9(10).
           05  TXN-CARD-ID         PIC 9(10).
           05  TXN-MERCHANT-ID     PIC 9(10).
           05  TXN-AMOUNT          PIC 9(10)V99.
           05  TXN-STATUS          PIC X(20).
           05  TXN-TIME            PIC X(26).
           05  TXN-DESCRIPTION     PIC X(500).
           05  TXN-CREATED-AT      PIC X(26).

      ******************************************************************
      * Transaction Input Parameters
      * 交易查詢輸入參數
      ******************************************************************
       01  TXN-INPUT-PARAMS.
           05  TXN-PARAM-ID        PIC 9(10).
           05  TXN-PARAM-CARD-ID   PIC 9(10).
           05  TXN-PARAM-HOURS     PIC 9(3).
           05  TXN-PARAM-THRESHOLD PIC 9(10)V99.
           05  TXN-PARAM-MINUTES   PIC 9(3).

      ******************************************************************
      * Transaction Output Array
      * 交易查詢結果陣列
      ******************************************************************
       01  TXN-OUTPUT-ARRAY.
           05  TXN-COUNT           PIC 9(5).
           05  TXN-ITEMS           OCCURS 100 TIMES.
               10  TXN-ITEM-ID         PIC 9(10).
               10  TXN-ITEM-CARD-ID    PIC 9(10).
               10  TXN-ITEM-MERCHANT-ID PIC 9(10).
               10  TXN-ITEM-AMOUNT     PIC 9(10)V99.
               10  TXN-ITEM-STATUS     PIC X(20).
               10  TXN-ITEM-TIME       PIC X(26).
               10  TXN-ITEM-DESC       PIC X(100).
