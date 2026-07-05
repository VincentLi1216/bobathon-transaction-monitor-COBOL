       IDENTIFICATION DIVISION.
       PROGRAM-ID. TXNQRY04.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Query Recent Transactions
      * 查詢最近的交易
      * Purpose: Retrieve transactions within specified hours
      * Input: JSON via stdin {"hours":24}
      * Output: JSON array of recent transactions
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
       COPY DBQRYWS.

       01  WS-INPUT-HOURS          PIC 9(4) VALUE 24.
       01  WS-HOURS-DISP           PIC Z(3)9.
       01  WS-JSON-OUTPUT-BUFFER   PIC X(50100).

       01  WS-PARSE-JUNK           PIC X(5000).
       01  WS-PARSE-REMAINDER      PIC X(5000).
       01  WS-PARSE-VALUE          PIC X(30).

       PROCEDURE DIVISION.

       MAIN-LOGIC.
           PERFORM INIT-PROGRAM
           PERFORM READ-INPUT-PARAMS
           PERFORM BUILD-QUERY
           PERFORM RUN-SQLITE-QUERY
           PERFORM BUILD-JSON-OUTPUT
           PERFORM DISPLAY-OUTPUT
           PERFORM CLEANUP-PROGRAM
           STOP RUN.

       INIT-PROGRAM.
      *    Initialize program variables
           MOVE '/tmp/txnqry04_out.json' TO WS-QRY-TEMP-FILE
           DISPLAY 'TXNQRY04: Starting query recent transactions'.

       READ-INPUT-PARAMS.
      *    Read hours parameter from the JSON request on stdin
           ACCEPT WS-JSON-INPUT

           UNSTRING WS-JSON-INPUT DELIMITED BY '"hours":'
               INTO WS-PARSE-JUNK WS-PARSE-REMAINDER
           END-UNSTRING
           UNSTRING WS-PARSE-REMAINDER DELIMITED BY ',' OR '}'
               INTO WS-PARSE-VALUE
           END-UNSTRING
           MOVE FUNCTION NUMVAL(WS-PARSE-VALUE) TO WS-INPUT-HOURS

           DISPLAY 'Querying transactions from last '
                   WS-INPUT-HOURS ' hours'.

       BUILD-QUERY.
           MOVE WS-INPUT-HOURS TO WS-HOURS-DISP
           STRING 'SELECT id, card_id AS cardId, merchant_id AS '
                  DELIMITED BY SIZE
                  'merchantId, amount, status, transaction_time AS '
                  DELIMITED BY SIZE
                  'transactionTime, description FROM transactions '
                  DELIMITED BY SIZE
                  'WHERE transaction_time >= datetime(''now'',''-'
                  DELIMITED BY SIZE
                  FUNCTION TRIM(WS-HOURS-DISP) DELIMITED BY SIZE
                  ' hours'') ORDER BY transaction_time DESC'
                  DELIMITED BY SIZE
                  INTO WS-QRY-SQL
           END-STRING.

       COPY DBQRYPROC.

       BUILD-JSON-OUTPUT.
      *    Build JSON output from the sqlite3 query result
           IF WS-QRY-ROW-COUNT = 0
               STRING '{"status":"success","data":[],"count":0,'
                      DELIMITED BY SIZE
                      '"hours":' DELIMITED BY SIZE
                      FUNCTION TRIM(WS-HOURS-DISP) DELIMITED BY SIZE
                      '}' DELIMITED BY SIZE
                      INTO WS-JSON-OUTPUT-BUFFER
               END-STRING
           ELSE
               MOVE WS-QRY-ROW-COUNT TO WS-QRY-ROW-COUNT-DISP
               STRING '{"status":"success","data":' DELIMITED BY SIZE
                      FUNCTION TRIM(WS-QRY-JSON-BUFFER)
                          DELIMITED BY SIZE
                      ',"count":' DELIMITED BY SIZE
                      FUNCTION TRIM(WS-QRY-ROW-COUNT-DISP)
                          DELIMITED BY SIZE
                      ',"hours":' DELIMITED BY SIZE
                      FUNCTION TRIM(WS-HOURS-DISP) DELIMITED BY SIZE
                      '}' DELIMITED BY SIZE
                      INTO WS-JSON-OUTPUT-BUFFER
               END-STRING
           END-IF.

       DISPLAY-OUTPUT.
      *    Output JSON to stdout
           DISPLAY WS-JSON-OUTPUT-BUFFER.

       CLEANUP-PROGRAM.
      *    Cleanup and exit
           DISPLAY 'TXNQRY04: Query completed'.

       END PROGRAM TXNQRY04.
