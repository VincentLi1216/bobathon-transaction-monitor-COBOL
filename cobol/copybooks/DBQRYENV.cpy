      ******************************************************************
      * SQLite Query Helper - FILE-CONTROL entry
      * Declares the file used to capture sqlite3 "-json" CLI output.
      * Used by: TXNQRY01-05, TXNSTAT (paired with DBQRYFD/DBQRYWS/
      * DBQRYPROC)
      ******************************************************************
           SELECT SQLITE-OUTPUT-FILE ASSIGN TO WS-QRY-TEMP-FILE
               ORGANIZATION IS LINE SEQUENTIAL.
