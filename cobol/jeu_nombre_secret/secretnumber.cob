IDENTIFICATION DIVISION.
PROGRAM-ID. SECRET.

DATA DIVISION.
WORKING-STORAGE SECTION.
01 WS-SAISIE PIC x(99).
01 WS-SAISIE-TEMP PIC 999.
01 WS-DIFFICULTY PIC 9.
01 WS-NB-ESSAIE PIC 9.
01 WS-NB-MAX PIC 999.
01 WS-HEURE PIC 9(8).
01 WS-ALEA PIC 9v9(8).
01 WS-SECRET PIC 999.


PROCEDURE DIVISION.
    DISPLAY "choississez une difficulté entre Stagiaire (tapper 1), Développeur (tapper 2), Légende COBOL (tapper 3)" WITH NO ADVANCING.
    ACCEPT WS-SAISIE.
    COMPUTE WS-DIFFICULTY = FUNCTION NUMVAL(WS-SAISIE).
    IF WS-DIFFICULTY > 3 OR WS-DIFFICULTY < 1
        DISPLAY "J'avait dis entre 1 et 3 mon lolou"
    ELSE 
        IF WS-DIFFICULTY = 1
            COMPUTE WS-NB-MAX = 20
            COMPUTE WS-NB-ESSAIE = 8
        END-IF
        IF WS-DIFFICULTY = 2
            COMPUTE WS-NB-MAX = 100
            COMPUTE WS-NB-ESSAIE = 7
        END-IF
        IF WS-DIFFICULTY = 3
            COMPUTE WS-NB-MAX = 500
            COMPUTE WS-NB-ESSAIE = 9
        END-IF

        ACCEPT WS-HEURE FROM TIME
        COMPUTE WS-ALEA = FUNCTION RANDOM(WS-HEURE)
        COMPUTE WS-SECRET = FUNCTION INTEGER (FUNCTION RANDOM * WS-NB-MAX) + 1
        *>DISPLAY WS-SECRET
        PERFORM WS-NB-ESSAIE TIMES
            DISPLAY "Deviner le nombre " WITH NO ADVANCING
            ACCEPT WS-SAISIE
            COMPUTE WS-SAISIE-TEMP = FUNCTION NUMVAL(WS-SAISIE)
            IF WS-SAISIE-TEMP = WS-SECRET
                DISPLAY " gagné "
                EXIT PERFORM
            END-IF
            IF WS-SAISIE-TEMP > WS-SECRET
                DISPLAY "Plus petit"
            ELSE 
                DISPLAY "Plus grand"
            END-IF
            IF WS-SAISIE-TEMP < WS-SECRET AND WS-SECRET - 10 < WS-SAISIE-TEMP
                DISPLAY "Chaud"
            ELSE 
                IF WS-SAISIE-TEMP > WS-SECRET AND WS-SECRET + 10 > WS-SAISIE-TEMP
                    DISPLAY "Chaud"
                END-IF
            END-IF
        END-PERFORM
        IF WS-SAISIE-TEMP NOT = WS-SECRET
            DISPLAY "raté le bon nombre était : " ws-secret
        END-IF
    END-IF
    STOP RUN.
