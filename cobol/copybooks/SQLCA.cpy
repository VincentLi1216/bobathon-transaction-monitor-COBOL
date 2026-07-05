      ******************************************************************
      * SQL Communication Area (SQLCA)
      * SQL 通訊區域 - 用於 SQL 錯誤處理
      * Used by: All programs that execute SQL statements
      ******************************************************************
       01  SQLCA.
           05  SQLCAID             PIC X(8).
           05  SQLCABC             PIC S9(9) COMP.
           05  SQLCODE             PIC S9(9) COMP.
           05  SQLERRM.
               10  SQLERRML        PIC S9(4) COMP.
               10  SQLERRMC        PIC X(70).
           05  SQLERRP             PIC X(8).
           05  SQLERRD             OCCURS 6 TIMES PIC S9(9) COMP.
           05  SQLWARN.
               10  SQLWARN0        PIC X.
               10  SQLWARN1        PIC X.
               10  SQLWARN2        PIC X.
               10  SQLWARN3        PIC X.
               10  SQLWARN4        PIC X.
               10  SQLWARN5        PIC X.
               10  SQLWARN6        PIC X.
               10  SQLWARN7        PIC X.
           05  SQLEXT              PIC X(8).

      ******************************************************************
      * SQL Return Codes
      * SQL 回傳碼常數
      ******************************************************************
       01  SQL-RETURN-CODES.
           05  SQL-SUCCESS         PIC S9(9) COMP VALUE 0.
           05  SQL-NOT-FOUND       PIC S9(9) COMP VALUE 100.
           05  SQL-ERROR           PIC S9(9) COMP VALUE -1.
