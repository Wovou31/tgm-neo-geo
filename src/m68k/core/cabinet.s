; BIOS entry points, MVS settings and score persistence.

end_fixed:
    org $30500

service_initial:
    cmpi.l #$54455354,$10f200
    beq read_records
    clr.b STATE_BIOS
    tst.b REQUEST_local
    bne service_title
    clr.w $100000
    clr.l $100004
    bsr first_records
    bsr op_new
    jmp $c00444

service_title:
    cmpi.b #2,REQUEST_local
    bcs return_bios
    tst.b $10fd82
    beq aes_boot
    clr.w PIECE_INTRO
    cmpi.b #3,REQUEST_local
    bne service_balance
    cmpi.l #$54474d31,SIGN
    beq service_balance
    move.w #12,PIECE_INTRO

service_balance:
    bsr op_restore
    move.b #1,STATE_BIOS
    clr.w IN_GAME
    move.b #3,$320000

service_end:
    rts

return_bios:
    move.w #$2700,sr
    move.b #0,WATCH
    tst.b CABINET
    beq op_stride_of_copy
    bsr op_write

op_stride_of_copy:
    clr.b CABINET
    clr.l SIGN
    tst.b IN_GAME
    beq check_j2
    move.b #3,IN_GAME

check_j2:
    tst.b IN_GAME+1
    beq output_service
    move.b #3,IN_GAME+1

output_service:
    jmp $c00444

entry:
    move.l d0,-(a7)
    clr.l DEBIT
    moveq #0,d0
    tst.b CABINET
    beq render_request
    tst.b $10fd82
    beq render_request
    tst.b OP_MENU
    bne render_request
    tst.b FINISH
    bne render_request
    tst.w END_AGE
    bne render_request
    tst.w MG_WAITING
    bne render_request
    tst.b PLAYERS
    bne join_game
    bsr op_shortcut
    beq render_request
    bra accept_launch

join_game:
    btst #7,JOY1
    bne accept_launch
    btst #0,REQUEST
    bne render_request

accept_launch:
    move.b REGISTERED,d0
    not.b d0
    and.b REQUEST,d0
    andi.b #3,d0
    beq render_request
    btst #0,d0
    beq take_j2
    move.b #1,IN_GAME
    move.b #1,DEBIT
    bset #0,REGISTERED

take_j2:
    btst #1,d0
    beq launch_game
    move.b #1,IN_GAME+1
    move.b #1,DEBIT+1
    bset #1,REGISTERED

launch_game:
    move.b #2,STATE_BIOS
    move.b #1,INPUT

render_request:
    move.b d0,REQUEST
    move.l (a7)+,d0
    rts

launch_right:
    cmpi.b #1,COUNTRY
    beq end_right
    tst.b OP_MENU
    bne end_right
    tst.b REGISTERED
    bne end_right
    btst #2,EDGE+2
    beq end_right
    bsr op_shortcut
    beq end_right
    cmpi.b #1,CREDITS
    bne end_right
    move.l #$01000000,DEBIT
    jsr $c00450
    tst.b DEBIT
    beq end_right
    move.b #2,REQUEST
    bsr entry
    jmp $c00456

end_right:
    rts

read_records:
    cmpi.l #$54474d33,SIGNATURE_RANK
    bne.s first_records
    bsr.s sum_records
    cmp.l SUM_RANK,d0
    bne.s first_records
    cmpi.l #$4a4f5552,SESSION_RANK
    beq.s records_ready
    bra.s first_day

first_records:
    clr.w LAST_RANK
    lea ranking_initial,a0
    lea RECORDS,a1
    bsr.s three_places
    move.l #$54474d33,SIGNATURE_RANK
    bsr.s seal_records

first_day:
    clr.w LAST_DAY
    lea ranking_initial+30,a0
    lea RECORDS+30,a1
    move.l #$4a4f5552,SESSION_RANK

three_places:
    moveq #14,d0

copy_places:
    move.w (a0)+,(a1)+
    dbra d0,copy_places

records_ready:
    rts

seal_records:
    bsr.s sum_records
    move.l d0,SUM_RANK
    rts

sum_records:
    lea RECORDS,a0
    moveq #0,d0
    moveq #14,d1

sum_place:
    rol.l #5,d0
    add.w (a0)+,d0
    dbra d1,sum_place
    rts

ranking_initial:
    dc.w 11
    dc.l 32400,$12000aff
    dc.w 10
    dc.l 28800,$020708ff
    dc.w 9
    dc.l 25200,$0d0008ff
    dc.w 6
    dc.l 21600,$0c0819ff
    dc.w 5
    dc.l 18000,$0a0011ff
    dc.w 4
    dc.l 14400,$0d0006ff
