      ******************************************************************
      * Card Record Copybook
      * 信用卡記錄資料結構
      * Used by: All card-related COBOL programs
      ******************************************************************
       01  CARD-RECORD.
           05  CARD-ID             PIC 9(10).
           05  CARD-NUMBER         PIC X(16).
           05  CARD-HOLDER-NAME    PIC X(100).
           05  CARD-STATUS         PIC X(20).
           05  CARD-CREATED-AT     PIC X(26).
           05  CARD-UPDATED-AT     PIC X(26).

      ******************************************************************
      * Card Masked Display
      * 信用卡遮罩顯示
      ******************************************************************
       01  CARD-MASKED.
           05  CARD-MASK-PREFIX    PIC X(15) VALUE '**** **** **** '.
           05  CARD-MASK-LAST4     PIC X(4).

      ******************************************************************
      * Card Input Parameters
      * 信用卡查詢輸入參數
      ******************************************************************
       01  CARD-INPUT-PARAMS.
           05  CARD-PARAM-ID       PIC 9(10).
           05  CARD-PARAM-NUMBER   PIC X(16).
