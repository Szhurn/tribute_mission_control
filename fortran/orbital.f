C       ORBITAL CALCULATOR
        PROGRAM ORBITAL
        IMPLICIT NONE
        CHARACTER*4 CTYPE
        INTEGER NUM
        DOUBLE PRECISION MU, PI, RE, ALT, PRD, VEL
        PARAMETER (MU = 398600.4418D0)
        PARAMETER (PI = 3.14159265358979D0)
        PARAMETER (RE = 6378.137D0)
        OPEN(UNIT=10, FILE='data/requests.dat', STATUS='OLD', ERR=20)
        READ(10,200,ERR=20,END=20) CTYPE, NUM, ALT
200     FORMAT(A4, I4, F10.2)
        CLOSE(10)
        IF (ALT .LE. 0.0D0) THEN
            WRITE(*,*) 'INVALID INPUT'
            STOP
        END IF
        PRD = 2 * PI * SQRT((RE + ALT)**3 / MU)
        VEL = SQRT(MU / (RE + ALT))
        WRITE(*,100) PRD
        WRITE(*,110) VEL
100     FORMAT(' PRD(SEC) = ', F14.4)
110     FORMAT(' VEL (KM/SEC) = ', F14.4)
        OPEN(UNIT=11, FILE='data/results.dat', STATUS='UNKNOWN')
        WRITE(11,300) NUM, PRD, VEL
300     FORMAT('ORBA', I4.4 '0000', F10.2, F8.3)
        CLOSE(11)
        STOP
20          WRITE(*,*) 'INVALID CHARACTERS'
        END

