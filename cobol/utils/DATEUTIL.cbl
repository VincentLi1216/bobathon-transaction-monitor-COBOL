       IDENTIFICATION DIVISION.
       PROGRAM-ID. DATEUTIL.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Date/Time Utility Module
      * 日期時間處理工具模組
      * Purpose: Format dates, calculate time differences
      ******************************************************************
       
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       COPY WSFIELDS.
       
       01  WS-DATE-WORK-FIELDS.
           05  WS-CURRENT-DATETIME PIC X(26).
           05  WS-FORMATTED-DATE   PIC X(26).
           05  WS-HOURS-AGO        PIC 9(3).
           05  WS-MINUTES-AGO      PIC 9(3).
       
       01  WS-DATE-PARTS.
           05  WS-YEAR             PIC 9(4).
           05  WS-MONTH            PIC 9(2).
           05  WS-DAY              PIC 9(2).
           05  WS-HOUR             PIC 9(2).
           05  WS-MINUTE           PIC 9(2).
           05  WS-SECOND           PIC 9(2).
           05  WS-MILLISEC         PIC 9(2).
       
       LINKAGE SECTION.
       01  LS-OPERATION            PIC X(20).
       01  LS-INPUT-DATE           PIC X(26).
       01  LS-OUTPUT-DATE          PIC X(26).
       01  LS-HOURS-PARAM          PIC 9(3).
       01  LS-RETURN-CODE          PIC 9(2).
       
       PROCEDURE DIVISION USING LS-OPERATION
                                LS-INPUT-DATE
                                LS-OUTPUT-DATE
                                LS-HOURS-PARAM
                                LS-RETURN-CODE.
       
       MAIN-LOGIC.
           MOVE 0 TO LS-RETURN-CODE
           
           EVALUATE LS-OPERATION
               WHEN 'GET_CURRENT'
                   PERFORM GET-CURRENT-DATETIME
               WHEN 'FORMAT_ISO8601'
                   PERFORM FORMAT-ISO8601
               WHEN 'CALC_HOURS_AGO'
                   PERFORM CALCULATE-HOURS-AGO
               WHEN OTHER
                   MOVE 3 TO LS-RETURN-CODE
           END-EVALUATE
           
           GOBACK.
       
       GET-CURRENT-DATETIME.
      *    Get current date and time in ISO 8601 format
           MOVE FUNCTION CURRENT-DATE TO WS-CURRENT-DATETIME
           MOVE WS-CURRENT-DATETIME TO LS-OUTPUT-DATE.
       
       FORMAT-ISO8601.
      *    Format date to ISO 8601 (YYYY-MM-DDTHH:MM:SS.mmm)
           MOVE LS-INPUT-DATE TO WS-CURRENT-DATETIME
           
           MOVE WS-CURRENT-DATETIME(1:4) TO WS-YEAR
           MOVE WS-CURRENT-DATETIME(5:2) TO WS-MONTH
           MOVE WS-CURRENT-DATETIME(7:2) TO WS-DAY
           MOVE WS-CURRENT-DATETIME(9:2) TO WS-HOUR
           MOVE WS-CURRENT-DATETIME(11:2) TO WS-MINUTE
           MOVE WS-CURRENT-DATETIME(13:2) TO WS-SECOND
           
           STRING WS-YEAR DELIMITED BY SIZE
                  '-' DELIMITED BY SIZE
                  WS-MONTH DELIMITED BY SIZE
                  '-' DELIMITED BY SIZE
                  WS-DAY DELIMITED BY SIZE
                  'T' DELIMITED BY SIZE
                  WS-HOUR DELIMITED BY SIZE
                  ':' DELIMITED BY SIZE
                  WS-MINUTE DELIMITED BY SIZE
                  ':' DELIMITED BY SIZE
                  WS-SECOND DELIMITED BY SIZE
                  INTO LS-OUTPUT-DATE
           END-STRING.
       
       CALCULATE-HOURS-AGO.
      *    Calculate datetime N hours ago
      *    Note: Simplified version, actual implementation would need
      *    proper date arithmetic
           MOVE LS-HOURS-PARAM TO WS-HOURS-AGO
           MOVE FUNCTION CURRENT-DATE TO WS-CURRENT-DATETIME
           MOVE WS-CURRENT-DATETIME TO LS-OUTPUT-DATE.
       
       END PROGRAM DATEUTIL.
