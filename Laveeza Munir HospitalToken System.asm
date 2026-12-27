; Hospital Token System - EMU8086
.MODEL SMALL
.STACK 100H

.DATA
MENU    DB 13,10,13,10,'===== HOSPITAL TOKEN SYSTEM =====',13,10
        DB '1. General OPD',13,10
        DB '2. Dental',13,10
        DB '3. Eye',13,10
        DB '4. Child',13,10
        DB '5. Summary and Exit',13,10
        DB 'Select department: $'
T1      DB 13,10,'Your Token: GEN-$'
T2      DB 13,10,'Your Token: DEN-$'
T3      DB 13,10,'Your Token: EYE-$'
T4      DB 13,10,'Your Token: CHD-$'
S1      DB 13,10,13,10,'General OPD : $'
S2      DB 13,10,'Dental      : $'
S3      DB 13,10,'Eye         : $'
S4      DB 13,10,'Child       : $'
FULLM   DB 13,10,'Tokens full for this department!$'
BADCH   DB 13,10,'Invalid choice!$'

C1      DB 0
C2      DB 0
C3      DB 0
C4      DB 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

SHOW_MENU:
    LEA DX, MENU
    CALL PRINT
    MOV AH, 01H          ; read choice
    INT 21H

    CMP AL, '1'
    JNE NOT_1
    CMP C1, 99
    JE  FULL
    INC C1
    LEA DX, T1
    CALL PRINT
    MOV AL, C1
    CALL PRINT_NUM
    JMP SHOW_MENU
NOT_1:
    CMP AL, '2'
    JNE NOT_2
    CMP C2, 99
    JE  FULL
    INC C2
    LEA DX, T2
    CALL PRINT
    MOV AL, C2
    CALL PRINT_NUM
    JMP SHOW_MENU
NOT_2:
    CMP AL, '3'
    JNE NOT_3
    CMP C3, 99
    JE  FULL
    INC C3
    LEA DX, T3
    CALL PRINT
    MOV AL, C3
    CALL PRINT_NUM
    JMP SHOW_MENU
NOT_3:
    CMP AL, '4'
    JNE NOT_4
    CMP C4, 99
    JE  FULL
    INC C4
    LEA DX, T4
    CALL PRINT
    MOV AL, C4
    CALL PRINT_NUM
    JMP SHOW_MENU
NOT_4:
    CMP AL, '5'
    JE  SUMMARY
    LEA DX, BADCH
    CALL PRINT
    JMP SHOW_MENU

FULL:
    LEA DX, FULLM
    CALL PRINT
    JMP SHOW_MENU

SUMMARY:
    LEA DX, S1
    CALL PRINT
    MOV AL, C1
    CALL PRINT_NUM
    LEA DX, S2
    CALL PRINT
    MOV AL, C2
    CALL PRINT_NUM
    LEA DX, S3
    CALL PRINT
    MOV AL, C3
    CALL PRINT_NUM
    LEA DX, S4
    CALL PRINT
    MOV AL, C4
    CALL PRINT_NUM

    MOV AH, 4CH
    INT 21H
MAIN ENDP

; print string whose address is in DX
PRINT PROC
    MOV AH, 09H
    INT 21H
    RET
PRINT ENDP

; print number 0-99 given in AL
PRINT_NUM PROC
    MOV AH, 0
    MOV BL, 10
    DIV BL               ; AL = tens, AH = ones
    MOV BH, AH
    CMP AL, 0
    JE  ONES
    MOV DL, AL
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
ONES:
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
    RET
PRINT_NUM ENDP

END MAIN
