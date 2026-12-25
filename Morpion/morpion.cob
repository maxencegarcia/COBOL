IDENTIFICATION DIVISION.
PROGRAM-ID. MORPION.

DATA DIVISION.
WORKING-STORAGE SECTION.
01 WS-1 PIC x(1) VALUE " ".
01 WS-2 PIC x(1) VALUE " ".
01 WS-3 PIC x(1) VALUE " ".
01 WS-4 PIC x(1) VALUE " ".
01 WS-5 PIC x(1) VALUE " ".
01 WS-6 PIC x(1) VALUE " ".
01 WS-7 PIC x(1) VALUE " ".
01 WS-8 PIC x(1) VALUE " ".
01 WS-9 PIC x(1) VALUE " ".
01 WS-I PIC 99.
01 WS-ERROR PIC 9 VALUE 0.
01 WS-SAISIE PIC 9.
01 WS-FIN PIC 9 VALUE 0.

PROCEDURE DIVISION.
MAIN-PARA.
    PERFORM 
        VARYING WS-I FROM 0 BY 1 UNTIL WS-I > 8
        IF WS-I = 0
            PERFORM AFFICHAGE-DEPART
        END-IF
        IF WS-ERROR = 1
            SUBTRACT 1 FROM WS-I
            MOVE 0 TO WS-ERROR
        END-IF
        IF FUNCTION MOD(WS-I, 2) = 0
            DISPLAY "Au tour du Joueur 1 entrer un nombre entre 1 et 9"
            ACCEPT WS-SAISIE
            EVALUATE TRUE
                WHEN WS-SAISIE = 1 AND WS-1 = " "
                    MOVE "O" TO WS-1
                WHEN WS-SAISIE = 2 AND WS-2 = " "
                    MOVE "O" TO WS-2
                WHEN WS-SAISIE = 3 AND WS-3 = " "
                    MOVE "O" TO WS-3
                WHEN WS-SAISIE = 4 AND WS-4 = " "
                    MOVE "O" TO WS-4
                WHEN WS-SAISIE = 5 AND WS-5 = " "
                    MOVE "O" TO WS-5
                WHEN WS-SAISIE = 6 AND WS-6 = " "
                    MOVE "O" TO WS-6
                WHEN WS-SAISIE = 7 AND WS-7 = " "
                    MOVE "O" TO WS-7
                WHEN WS-SAISIE = 8 AND WS-8 = " "
                    MOVE "O" TO WS-8
                WHEN WS-SAISIE = 9 AND WS-9 = " "
                    MOVE "O" TO WS-9
                WHEN OTHER 
                    DISPLAY "Case deja prise ou pas valide merci de changer"
                    MOVE 1 TO WS-ERROR
            END-EVALUATE
        ELSE
            DISPLAY "Au tour du Joueur 2 entrer un nombre entre 1 et 9"
            ACCEPT WS-SAISIE
            EVALUATE TRUE
                WHEN WS-SAISIE = 1 AND WS-1 = " "
                    MOVE "X" TO WS-1
                WHEN WS-SAISIE = 2 AND WS-2 = " "
                    MOVE "X" TO WS-2
                WHEN WS-SAISIE = 3 AND WS-3 = " "
                    MOVE "X" TO WS-3
                WHEN WS-SAISIE = 4 AND WS-4 = " "
                    MOVE "X" TO WS-4
                WHEN WS-SAISIE = 5 AND WS-5 = " "
                    MOVE "X" TO WS-5
                WHEN WS-SAISIE = 6 AND WS-6 = " "
                    MOVE "X" TO WS-6
                WHEN WS-SAISIE = 7 AND WS-7 = " "
                    MOVE "X" TO WS-7
                WHEN WS-SAISIE = 8 AND WS-8 = " "
                    MOVE "X" TO WS-8
                WHEN WS-SAISIE = 9 AND WS-9 = " "
                    MOVE "X" TO WS-9
                WHEN OTHER 
                    DISPLAY "Case deja prise ou pas valide merci de changer"
                    MOVE 1 TO WS-ERROR
            END-EVALUATE
        END-IF
        PERFORM AFFICHAGE
        PERFORM VERIF-VICTOIRE
        IF WS-FIN = 1
            EXIT PERFORM
        END-IF
    END-PERFORM.
    STOP RUN.

AFFICHAGE.
DISPLAY WS-1 "|" WS-2 "|" WS-3.
DISPLAY WS-4 "|" WS-5 "|" WS-6.
DISPLAY WS-7 "|" WS-8 "|" WS-9.

AFFICHAGE-DEPART.
DISPLAY "1|2|3".
DISPLAY "4|5|6".
DISPLAY "7|8|9".


VERIF-VICTOIRE.
    IF (WS-1 NOT = " " AND WS-1 = WS-2 AND WS-2 = WS-3) OR
       (WS-4 NOT = " " AND WS-4 = WS-5 AND WS-5 = WS-6) OR
       (WS-7 NOT = " " AND WS-7 = WS-8 AND WS-8 = WS-9) OR
       (WS-1 NOT = " " AND WS-1 = WS-4 AND WS-4 = WS-7) OR
       (WS-2 NOT = " " AND WS-2 = WS-5 AND WS-5 = WS-8) OR
       (WS-3 NOT = " " AND WS-3 = WS-6 AND WS-6 = WS-9) OR
       (WS-1 NOT = " " AND WS-1 = WS-5 AND WS-5 = WS-9) OR
       (WS-3 NOT = " " AND WS-3 = WS-5 AND WS-5 = WS-7)
        DISPLAY "Victoire !"
        MOVE 1 TO WS-FIN
    END-IF.

