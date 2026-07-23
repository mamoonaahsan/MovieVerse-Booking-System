;=========================================
; MovieVerse Booking System
; Part 1 - Main Menu
; EMU8086
;=========================================

.MODEL SMALL
.STACK 100H

.DATA

heading    DB 13,10,'====== MovieVerse Booking System ======',13,10,'$'

menu1       DB '1. Book Ticket',13,10,'$'
menu2       DB '2. Cancel Ticket',13,10,'$'
menu3       DB '3. View Available Seats',13,10,'$'
menu4       DB '4. Show Total Earnings',13,10,'$'
menu5       DB '5. Exit',13,10,'$'
seatMsg     DB    13,10,'Available Seats: $'

movieMsg    DB 13,10,'Select Movie',13,10,'$'
movie1      DB '1. Avengers',13,10,'$'
movie2      DB '2. Avatar',13,10,'$'
movie3      DB '3. Jurassic World',13,10,'$'
movie4      DB '4. Spider-Man',13,10,'$'
movie5      DB '5. Fast & Furious',13,10,'$'
movie6      DB '6. Mission Impossible',13,10,'$'

ticketMsg   DB 13,10,'Enter Number of Tickets (1-9): $'
successMsg  DB 13,10,'Booking Successful!',13,10,'$'
billMsg     DB 13,10,'Total Bill: $'
cancelMsg   DB 13,10,'Ticket Cancelled Successfully!',13,10,'$'
noTicketMsg DB 13,10,'No Tickets To Cancel!',13,10,'$'
earnMsg     DB 13,10,'Total Earnings: $'
movieChoice DB ?
ticketCount DB ?
choiceMsg   DB 13,10,'Enter Your Choice : $'
invalidMsg  DB 13,10,'Invalid Choice!',13,10,'$'
exitMsg     DB 13,10,'Thank You For Using MovieVerse!$'
cancelTicketMsg DB 13,10,'Enter Number of Tickets to Cancel (1-9): $'
billAmount  DW 0
ticketsLeft DB 120
ticketPrice DW 1000
totalEarn   DW 0
.CODE

MAIN:

MOV AX,@DATA
MOV DS,AX

MENU:

LEA DX,heading
MOV AH,09H
INT 21H

LEA DX,menu1
MOV AH,09H
INT 21H

LEA DX,menu2
MOV AH,09H
INT 21H

LEA DX,menu3
MOV AH,09H
INT 21H

LEA DX,menu4
MOV AH,09H
INT 21H

LEA DX,menu5
MOV AH,09H
INT 21H

LEA DX,choiceMsg
MOV AH,09H
INT 21H

MOV AH,01H
INT 21H

CMP AL,'1'
JNE NEXT1
JMP BOOK
NEXT1:
CMP AL,'2'
JNE NEXT2
JMP CANCEL
NEXT2:

CMP AL,'3'
JNE NEXT3
JMP SEATS
NEXT3:

CMP AL,'4'
JNE NEXT4
JMP EARNINGS
NEXT4:

CMP AL,'5'
JNE INVALID
JMP EXIT

INVALID:

LEA DX,invalidMsg
MOV AH,09H
INT 21H

JMP MENU

;============ Labels ============

BOOK:

LEA DX,movieMsg
MOV AH,09H
INT 21H

LEA DX,movie1
MOV AH,09H
INT 21H

LEA DX,movie2
MOV AH,09H
INT 21H

LEA DX,movie3
MOV AH,9H
INT 21H

LEA DX,movie4
MOV AH,09H
INT 21H

LEA DX,movie5
MOV AH,9
INT 21H

LEA DX,movie6
MOV AH,09H
INT 21H

MOV AH,01H
INT 21H

MOV movieChoice,AL

CMP AL,'1'
JE GETTICKET

CMP AL,'2'
JE GETTICKET

CMP AL,'3'
JE GETTICKET

CMP AL,'4'
JE GETTICKET

CMP AL,'5'
JE GETTICKET

CMP AL,'6'
JE GETTICKET

JMP BADMOVIE

BADMOVIE:

LEA DX,invalidMsg
MOV AH,09H
INT 21H
JMP MENU

GETTICKET:

LEA DX,ticketMsg
MOV AH,09H
INT 21H

MOV AH,01H
INT 21H

SUB AL,30H
MOV ticketCount,AL
CMP AL,0
JNE CONT1
JMP MENU
CONT1:

CMP AL,ticketsLeft
JBE CONT2
JMP MENU 
CONT2:

SUB ticketsLeft,AL

MOV AL,ticketCount
CBW
MOV BX,ticketPrice
MUL BX

MOV billAmount,AX
ADD totalEarn,AX

LEA DX,billMsg
MOV AH,09H
INT 21H

MOV AX,billAmount
CALL PRINT_NUM

LEA DX,successMsg
MOV AH,09H
INT 21H

JMP MENU

CANCEL:

CMP ticketsLeft,120
JE NOTICKET

LEA DX,cancelTicketMsg
MOV AH,09H
INT 21H

MOV AH,01H
INT 21H

SUB AL,30H
MOV ticketCount,AL

MOV AL,ticketCount
ADD ticketsLeft,AL

MOV AL,ticketCount
CBW
MOV BX,ticketPrice
MUL BX

SUB totalEarn,AX

LEA DX,cancelMsg
MOV AH,09H
INT 21H

JMP MENU

NOTICKET:

LEA DX,noTicketMsg
MOV AH,09H
INT 21H

JMP MENU

SEATS:

LEA DX,seatMsg
MOV AH,09H
INT 21H

MOV AX,0
MOV AL,ticketsLeft
CALL PRINT_NUM

JMP MENU
EARNINGS:

LEA DX,earnMsg
MOV AH,09H
INT 21H

MOV AX,totalEarn
CALL PRINT_NUM

JMP MENU

EXIT:

LEA DX,exitMsg
MOV AH,09H
INT 21H

MOV AH,4CH
INT 21H

PRINT_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX,0
    MOV BX,10

DIVIDE:
    MOV DX,0
    DIV BX
    PUSH DX
    INC CX
    CMP AX,0
    JNE DIVIDE

PRINT:
    POP DX
    ADD DL,30H
    MOV AH,02H
    INT 21H
    LOOP PRINT

    POP DX
    POP CX
    POP BX
    POP AX
    RET

PRINT_NUM ENDP

MAIN ENDP
END MAIN