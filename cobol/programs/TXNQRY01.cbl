       IDENTIFICATION DIVISION.
       PROGRAM-ID. TXNQRY01.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Query All Transactions
      * 查詢所有交易
      * Purpose: Retrieve all transactions from database
      * Output: JSON array of transactions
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
       COPY TXNREC.
       COPY CARDREC.
       COPY MERCHREC.
       COPY DBQRYWS.

       01  WS-JSON-OUTPUT-BUFFER   PIC X(50100).

       PROCEDURE DIVISION.

       MAIN-LOGIC.
           PERFORM INIT-PROGRAM
           PERFORM RUN-SQLITE-QUERY
           PERFORM BUILD-JSON-OUTPUT
           PERFORM DISPLAY-OUTPUT
           PERFORM CLEANUP-PROGRAM
           STOP RUN.

       INIT-PROGRAM.
      *    Initialize program variables
           MOVE '/tmp/txnqry01_out.json' TO WS-QRY-TEMP-FILE

           STRING 'SELECT id, card_id AS cardId, merchant_id AS '
                  DELIMITED BY SIZE
                  'merchantId, amount, status, transaction_time AS '
                  DELIMITED BY SIZE
                  'transactionTime, description FROM transactions '
                  DELIMITED BY SIZE
                  'ORDER BY transaction_time DESC' DELIMITED BY SIZE
                  INTO WS-QRY-SQL
           END-STRING

      *    Log program start
           DISPLAY 'TXNQRY01: Starting query all transactions'.

       COPY DBQRYPROC.

       BUILD-JSON-OUTPUT.
      *    Build JSON output from the sqlite3 query result
           IF WS-QRY-ROW-COUNT = 0
               MOVE '{"status":"success","data":[],"count":0}'
                   TO WS-JSON-OUTPUT-BUFFER
           ELSE
               MOVE WS-QRY-ROW-COUNT TO WS-QRY-ROW-COUNT-DISP
               STRING '{"status":"success","data":' DELIMITED BY SIZE
                      FUNCTION TRIM(WS-QRY-JSON-BUFFER)
                          DELIMITED BY SIZE
                      ',"count":' DELIMITED BY SIZE
                      FUNCTION TRIM(WS-QRY-ROW-COUNT-DISP)
                          DELIMITED BY SIZE
                      '}' DELIMITED BY SIZE
                      INTO WS-JSON-OUTPUT-BUFFER
               END-STRING
           END-IF.

       DISPLAY-OUTPUT.
      *    Output JSON to stdout for Node.js to capture
           DISPLAY WS-JSON-OUTPUT-BUFFER.

       CLEANUP-PROGRAM.
      *    Cleanup and exit
           DISPLAY 'TXNQRY01: Query completed successfully'.

       END PROGRAM TXNQRY01.
