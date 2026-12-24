C       ORBITAL CALCULATOR
        PROGRAM ORBITAL
        IMPLICIT NONE
        DOUBLE PRECISION MU, PI, RE, ALT, PRD, VEL
        PARAMETER (MU = 398600.4418D0)
        PARAMETER (PI = 3.14159265358979D0)
        PARAMETER (RE = 6378.137D0)
10      WRITE(*,*) 'ENTER ALTITUDE (KM)'
        READ(*,*,ERR=20) ALT
        IF (ALT .LE. 0.0D0) THEN
            WRITE(*,*) 'INVALID INPUT'
            GOTO 10
        END IF
        PRD = 2 * PI * SQRT((RE + ALT)**3 / MU)
        VEL = SQRT(MU / (RE + ALT))
        WRITE(*,100) PRD
        WRITE(*,110) VEL
100     FORMAT(' PRD(SEC) = ', F14.4)
110     FORMAT(' VEL (KM/SEC) = ', F14.4)
        STOP
20          WRITE(*,*) 'INVALID CHARACTERS'
            GOTO 10
        END

