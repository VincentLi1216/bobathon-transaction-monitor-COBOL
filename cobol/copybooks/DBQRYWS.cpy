      ******************************************************************
      * SQLite Query Helper - Working Storage
      * Shared fields for programs that shell out to the sqlite3 CLI
      * to run a read-only query and load the "-json" result back into
      * COBOL. See DBQRYPROC.cpy for the paragraphs that use these.
      ******************************************************************
      *    Path is relative to cwd when spawned by cobol-bridge.js,
      *    which runs programs with cwd = cobol/build/bin.
       01  WS-DB-FILE              PIC X(100) VALUE
           '../../../database/uitc_db.sqlite3'.
       01  WS-QRY-TEMP-FILE        PIC X(100).
       01  WS-QRY-SQL              PIC X(500).
       01  WS-QRY-SHELL-CMD        PIC X(1200).
       01  WS-QRY-JSON-BUFFER      PIC X(50000).
       01  WS-QRY-BUF-PTR          PIC 9(6).
       01  WS-QRY-ROW-COUNT        PIC 9(6) VALUE 0.
       01  WS-QRY-ROW-COUNT-DISP   PIC Z(5)9.
       01  WS-QRY-EOF              PIC X VALUE 'N'.

      *    Used only by STRIP-JSON-ARRAY-BRACKETS (single-row queries)
       01  WS-QRY-JSON-RAW         PIC X(50000).
       01  WS-QRY-JSON-OBJECT      PIC X(50000).
       01  WS-QRY-TRIMMED-LEN      PIC 9(6).
       01  WS-QRY-INNER-LEN        PIC 9(6).
