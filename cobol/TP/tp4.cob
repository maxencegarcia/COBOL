IDENTIFICATION DIVISION.
PROGRAM-ID. NOTE.

DATA DIVISION.
WORKING-STORAGE SECTION.
01 WS-SAISIE PIC x(99).
01 WS-NOTE PIC 99v99.

PROCEDURE DIVISION.
    DISPLAY "Note sur 20 : " WITH NO ADVANCING.
    ACCEPT WS-SAISIE.
    COMPUTE WS-NOTE = FUNCTION NUMVAL(WS-SAISIE).
    IF WS-NOTE > 20 OR WS-NOTE < 0
        DISPLAY "Note impossible"
    ELSE
        EVALUATE TRUE *> equivaut a un switch case
            WHEN WS-NOTE >= 16
                DISPLAY "tres bien"
            WHEN WS-NOTE >= 14 *> fait office un peu de else comme un switch case avec des return a chaque fois
                DISPLAY "bien"
            WHEN WS-NOTE >= 12
                DISPLAY "assez bien"
            WHEN WS-NOTE >= 10
                DISPLAY "passable"
            WHEN OTHER *> equivaut un peut a un else général
                DISPLAY "pas bien"
        END-EVALUATE
    END-IF.
    IF FUNCTION MOD(WS-NOTE, 2) = 0
        DISPLAY "note paire"
    ELSE 
        DISPLAY "note impaire"
    END-IF.
    STOP RUN.
