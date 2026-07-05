       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOGGER.
       AUTHOR. IBM Bob Workshop.
      ******************************************************************
      * Logger Utility Module
      * 日誌記錄工具模組
      * Purpose: Write log messages to file with timestamp and level
      ******************************************************************
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT LOG-FILE ASSIGN TO 'logs/application.log'
               ORGANIZATION IS LINE SEQUENTIAL
               ACCESS MODE IS SEQUENTIAL
               FILE STATUS IS WS-LOG-FILE-STATUS.
       
       DATA DIVISION.
       FILE SECTION.
       FD  LOG-FILE.
       01  LOG-RECORD              PIC X(500).
       
       WORKING-STORAGE SECTION.
       COPY WSFIELDS.
       
       01  WS-LOG-FILE-STATUS      PIC XX.
       01  WS-LOG-LEVEL            PIC X(10).
       01  WS-LOG-MESSAGE          PIC X(400).
       01  WS-LOG-TIMESTAMP        PIC X(26).
       01  WS-LOG-FORMATTED        PIC X(500).
       
       01  LOG-LEVELS.
           05  LOG-DEBUG           PIC X(10) VALUE 'DEBUG'.
           05  LOG-INFO            PIC X(10) VALUE 'INFO'.
           05  LOG-WARN            PIC X(10) VALUE 'WARN'.
           05  LOG-ERROR           PIC X(10) VALUE 'ERROR'.
       
       LINKAGE SECTION.
       01  LS-LOG-LEVEL            PIC X(10).
       01  LS-LOG-MESSAGE          PIC X(400).
       01  LS-RETURN-CODE          PIC 9(2).
       
       PROCEDURE DIVISION USING LS-LOG-LEVEL 
                                LS-LOG-MESSAGE 
                                LS-RETURN-CODE.
       
       MAIN-LOGIC.
           PERFORM INIT-LOGGER
           PERFORM GET-TIMESTAMP
           PERFORM FORMAT-LOG-MESSAGE
           PERFORM WRITE-LOG
           PERFORM CLEANUP-LOGGER
           GOBACK.
       
       INIT-LOGGER.
           MOVE 0 TO LS-RETURN-CODE
           MOVE LS-LOG-LEVEL TO WS-LOG-LEVEL
           MOVE LS-LOG-MESSAGE TO WS-LOG-MESSAGE
           
           OPEN EXTEND LOG-FILE
           IF WS-LOG-FILE-STATUS NOT = '00' AND 
              WS-LOG-FILE-STATUS NOT = '05'
           THEN
               MOVE 1 TO LS-RETURN-CODE
           END-IF.
       
       GET-TIMESTAMP.
           MOVE FUNCTION CURRENT-DATE TO WS-LOG-TIMESTAMP.
       
       FORMAT-LOG-MESSAGE.
           STRING WS-LOG-TIMESTAMP DELIMITED BY SIZE
                  ' [' DELIMITED BY SIZE
                  WS-LOG-LEVEL DELIMITED BY SPACE
                  '] ' DELIMITED BY SIZE
                  WS-LOG-MESSAGE DELIMITED BY SIZE
                  INTO WS-LOG-FORMATTED
           END-STRING.
       
       WRITE-LOG.
           IF LS-RETURN-CODE = 0
           THEN
               MOVE WS-LOG-FORMATTED TO LOG-RECORD
               WRITE LOG-RECORD
               IF WS-LOG-FILE-STATUS NOT = '00'
               THEN
                   MOVE 1 TO LS-RETURN-CODE
               END-IF
           END-IF.
       
       CLEANUP-LOGGER.
           CLOSE LOG-FILE.
       
       END PROGRAM LOGGER.
