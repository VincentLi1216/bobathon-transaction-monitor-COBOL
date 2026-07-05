      ******************************************************************
      * SQLite Query Helper - Procedures
      * RUN-SQLITE-QUERY: runs WS-QRY-SQL against WS-DB-FILE via the
      * sqlite3 CLI ("-json" mode) and loads the result into
      * WS-QRY-JSON-BUFFER, with WS-QRY-ROW-COUNT set to the number of
      * rows returned. Caller must set WS-QRY-TEMP-FILE (a program-
      * specific path) and WS-QRY-SQL before calling.
      *
      * STRIP-JSON-ARRAY-BRACKETS: for single-row queries, converts the
      * one-element JSON array in WS-QRY-JSON-BUFFER (e.g. [{"id":1}])
      * into the bare object in WS-QRY-JSON-OBJECT (e.g. {"id":1}).
      * Only valid when WS-QRY-ROW-COUNT = 1.
      ******************************************************************
       RUN-SQLITE-QUERY.
           MOVE SPACES TO WS-QRY-JSON-BUFFER
           MOVE 0 TO WS-QRY-ROW-COUNT
           MOVE 1 TO WS-QRY-BUF-PTR
           MOVE 'N' TO WS-QRY-EOF
           MOVE SPACES TO WS-QRY-SHELL-CMD

           STRING 'sqlite3 -json "' DELIMITED BY SIZE
                  FUNCTION TRIM(WS-DB-FILE) DELIMITED BY SIZE
                  '" "' DELIMITED BY SIZE
                  FUNCTION TRIM(WS-QRY-SQL) DELIMITED BY SIZE
                  '" > ' DELIMITED BY SIZE
                  FUNCTION TRIM(WS-QRY-TEMP-FILE) DELIMITED BY SIZE
                  ' 2>/dev/null' DELIMITED BY SIZE
                  INTO WS-QRY-SHELL-CMD
           END-STRING

           CALL 'SYSTEM' USING WS-QRY-SHELL-CMD

           OPEN INPUT SQLITE-OUTPUT-FILE
           PERFORM UNTIL WS-QRY-EOF = 'Y'
               READ SQLITE-OUTPUT-FILE
                   AT END
                       MOVE 'Y' TO WS-QRY-EOF
                   NOT AT END
                       ADD 1 TO WS-QRY-ROW-COUNT
                       STRING FUNCTION TRIM(SQLITE-OUTPUT-RECORD)
                              DELIMITED BY SIZE
                              INTO WS-QRY-JSON-BUFFER
                              WITH POINTER WS-QRY-BUF-PTR
                       END-STRING
               END-READ
           END-PERFORM
           CLOSE SQLITE-OUTPUT-FILE

           MOVE SPACES TO WS-QRY-SHELL-CMD
           STRING 'rm -f "' DELIMITED BY SIZE
                  FUNCTION TRIM(WS-QRY-TEMP-FILE) DELIMITED BY SIZE
                  '"' DELIMITED BY SIZE
                  INTO WS-QRY-SHELL-CMD
           END-STRING
           CALL 'SYSTEM' USING WS-QRY-SHELL-CMD.

       STRIP-JSON-ARRAY-BRACKETS.
           MOVE FUNCTION TRIM(WS-QRY-JSON-BUFFER) TO WS-QRY-JSON-RAW
           COMPUTE WS-QRY-TRIMMED-LEN =
               FUNCTION LENGTH(FUNCTION TRIM(WS-QRY-JSON-BUFFER))
           COMPUTE WS-QRY-INNER-LEN = WS-QRY-TRIMMED-LEN - 2
           MOVE SPACES TO WS-QRY-JSON-OBJECT
           MOVE WS-QRY-JSON-RAW(2:WS-QRY-INNER-LEN)
               TO WS-QRY-JSON-OBJECT.
