IDENTIFICATION DIVISION.
PROGRAM-ID. FICHE.

DATA DIVISION.
WORKING-STORAGE SECTION.
01 WS-AGE PIC 99 VALUE 19.
01 WS-PRENOM PIC x(99) VALUE "Maxence". 
01 WS-MOYENNE PIC 99v99 VALUE 14.75. *> le 9 permet de dire qu'il y a un chiffre de 0 a 9 le V indique ou est la virgule
01 WS-SOLDE PIC S9(5)v99 VALUE -42.15. *> le S sert a signifier le signe le 5 le nombre de chiffre avant la virgule
01 WS-VILLE PIC x(99) VALUE "ST Claude".
01 WS-TAILLE PIC 9v99 VALUE 1.72.

PROCEDURE DIVISION.
    DISPLAY "Prenom : " WS-PRENOM.
    DISPLAY "AGE : " WS-AGE.
    DISPLAY "Taille : " WS-TAILLE.
    DISPLAY "Ville : " WS-VILLE.
    DISPLAY "Moyenne : " WS-MOYENNE.
    DISPLAY "Solde : " WS-SOLDE.
    MOVE "ALEX" TO WS-PRENOM.
    ADD 1 TO WS-AGE.
    DISPLAY "Apres changement " WS-PRENOM "a " WS-AGE.
    STOP RUN.

