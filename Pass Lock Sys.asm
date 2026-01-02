.MODEL SMALL
.STACK 100H

.DATA
msgSetPwd   DB "Set Password: $"
msgLogin    DB "Enter Password: $"
msgSuccess  DB "Login Successful!$"
msgFail     DB "Wrong Password!$"
msgLocked   DB "System Locked!$"
msgMenu     DB "1.Change Password  2.System Status  3.Logout$"
msgChoice   DB "Enter Choice: $"
msgStatus   DB "System Active$"

password    DB 10 DUP(?)
inputPwd    DB 10 DUP(?)
pwdLen      DB 0
attempts    DB 0
maxTry      DB 3
locked      DB 0

.CODE
MAIN PROC

MOV AX,@DATA
MOV DS,AX

; =========================
; SET PASSWORD
; =========================
SET_PASSWORD:
MOV AH,02H ; New line
MOV DL,0DH 
INT 21H
MOV DL,0AH
INT 21H
LEA DX,msgSetPwd
MOV AH,09H
INT 21H

LEA SI,password
MOV CL,0

SET_PWD_LOOP:
MOV AH,01H
INT 21H
CMP AL,0DH
JE SET_DONE
MOV [SI],AL
INC SI
INC CL
JMP SET_PWD_LOOP

SET_DONE:
MOV pwdLen,CL
MOV attempts,0

; =========================
; LOGIN START
; =========================
LOGIN_START:
CMP locked,1
JE SYSTEM_LOCKED

MOV AH,02H ; New line
MOV DL,0DH 
INT 21H
MOV DL,0AH
INT 21H
LEA DX,msgLogin
MOV AH,09H
INT 21H

LEA SI,inputPwd
MOV CL,0

LOGIN_INPUT:
MOV AH,01H
INT 21H
CMP AL,0DH
JE CHECK_PASSWORD
MOV [SI],AL
INC SI
INC CL
JMP LOGIN_INPUT

; =========================
; PASSWORD CHECK
; =========================
CHECK_PASSWORD:
MOV BL,pwdLen
CMP CL,BL
JNE LOGIN_FAIL

LEA SI,password
LEA DI,inputPwd
MOV CX,0
MOV CL,pwdLen

COMPARE_LOOP:
MOV AL,[SI]
CMP AL,[DI]
JNE LOGIN_FAIL
INC SI
INC DI
LOOP COMPARE_LOOP

; =========================
; LOGIN SUCCESS
; ========================= 
MOV AH,02H ; New line
MOV DL,0DH 
INT 21H
MOV DL,0AH
INT 21H
LEA DX,msgSuccess
MOV AH,09H
INT 21H
MOV attempts,0
JMP MENU

; =========================
; LOGIN FAIL
; =========================
LOGIN_FAIL:
MOV AH,02H ; New line
MOV DL,0DH 
INT 21H
MOV DL,0AH
INT 21H
LEA DX,msgFail
MOV AH,09H
INT 21H
INC attempts
MOV AL,attempts
CMP AL,maxTry
JL LOGIN_START
MOV locked,1
JMP SYSTEM_LOCKED

; =========================
; USER MENU
; =========================
MENU: 
MOV AH,02H ; New line
MOV DL,0DH 
INT 21H
MOV DL,0AH
INT 21H
LEA DX,msgMenu
MOV AH,09H
INT 21H

MOV AH,02H ; New line
MOV DL,0DH 
INT 21H
MOV DL,0AH
INT 21H
LEA DX,msgChoice
MOV AH,09H
INT 21H

MOV AH,01H
INT 21H

CMP AL,'1'
JE SET_PASSWORD
CMP AL,'2'
JE STATUS
CMP AL,'3'
JE LOGIN_START
JMP MENU

STATUS: 
MOV AH,02H ; New line
MOV DL,0DH 
INT 21H
MOV DL,0AH
INT 21H
LEA DX,msgStatus
MOV AH,09H
INT 21H
JMP MENU

; =========================
; SYSTEM LOCKED
; =========================
SYSTEM_LOCKED:
MOV AH,02H ; New line
MOV DL,0DH 
INT 21H
MOV DL,0AH
INT 21H
LEA DX,msgLocked
MOV AH,09H
INT 21H

HLT

MOV AX,4C00H
INT 21H

MAIN ENDP
END MAIN