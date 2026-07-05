      ******************************************************************
      * Merchant Record Copybook
      * 商店記錄資料結構
      * Used by: All merchant-related COBOL programs
      ******************************************************************
       01  MERCHANT-RECORD.
           05  MERCH-ID            PIC 9(10).
           05  MERCH-NAME          PIC X(200).
           05  MERCH-CATEGORY      PIC X(50).
           05  MERCH-LOCATION      PIC X(200).
           05  MERCH-CREATED-AT    PIC X(26).

      ******************************************************************
      * Merchant Input Parameters
      * 商店查詢輸入參數
      ******************************************************************
       01  MERCH-INPUT-PARAMS.
           05  MERCH-PARAM-ID      PIC 9(10).
           05  MERCH-PARAM-CATEGORY PIC X(50).
