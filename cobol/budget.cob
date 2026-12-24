      * COST FOR LAUNCHES
       IDENTIFICATION DIVISION.
       PROGRAM-ID. BUDGET.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
            SELECT COST-FILE ASSIGN TO 'data/costs.dat'
                ORGANIZATION IS LINE SEQUENTIAL.
       DATA DIVISION.
       FILE SECTION.
       FD  COST-FILE.
       01  COST-REC.
           05  SR-NAME         PIC X(15).
           05  SR-COST         PIC 9(6)V99. 
       WORKING-STORAGE SECTION.
       01  WS-EOF              PIC X        VALUE 'N'.
       01  WS-TOTAL            PIC 9(7)V99  VALUE ZERO.
       01  WS-TOTAL-OUT        PIC $$,$$$,$$9.99.
       PROCEDURE DIVISION.
       MAIN-PARA.
           OPEN INPUT COST-FILE.
           PERFORM READ-PARA.
           PERFORM ADD-PARA UNTIL WS-EOF = 'Y'.
           CLOSE COST-FILE.
           MOVE WS-TOTAL TO WS-TOTAL-OUT.
           DISPLAY ' TOTAL COST: ' WS-TOTAL-OUT.
           STOP RUN.
       ADD-PARA.
           ADD SR-COST TO WS-TOTAL.
           PERFORM READ-PARA.
       READ-PARA.
           READ COST-FILE
                AT END MOVE 'Y' TO WS-EOF.  

