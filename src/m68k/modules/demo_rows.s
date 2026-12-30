; Set up the row buffer for the attract sequence.

RANK_BUFFER = $104000
RANK_LETTERS = $fa20+102
RANK_GRADES = RANK_LETTERS+47
RANK_DIGITS = RANK_GRADES+19
    lea STRIPS_SCORES,a0
    lea RANK_BUFFER,a2
    move.w #359,d0

rank_model:
    move.l (a0)+,(a2)+
    dbra d0,rank_model
    lea RANK_BUFFER,a2
    lea RECORDS,a3
    moveq #1,d7

rank_line:
    cmpi.b #$fe,9(a3)
    bne rank_without_green
    lea 6(a2),a0
    moveq #16,d0

rank_green:
    move.b #137,(a0)
    addq.l #8,a0
    dbra d0,rank_green

rank_without_green:
    lea 6(a3),a0
    lea 18*8+4(a2),a4
    moveq #2,d2

rank_initial:
    moveq #0,d0
    move.b (a0)+,d0
    cmpi.w #46,d0
    bcs rank_valid
    moveq #46,d0

rank_valid:
    addi.w #RANK_LETTERS,d0
    move.w d0,(a4)
    addq.l #8,a4
    dbra d2,rank_initial
    move.w (a3),d0
    cmpi.w #18,d0
    bls rank_grade
    moveq #0,d0

rank_grade:
    cmpi.w #9,d0
    bcs rank_ordinary
    move.b #139,2(a4)

rank_ordinary:
    addi.w #RANK_GRADES,d0
    move.w d0,(a4)
    addq.l #8,a4
    move.l 2(a3),d0
    cmpi.l #360000,d0
    bcs rank_timer
    move.l #359999,d0

rank_timer:
    divu #3600,d0
    move.l d0,d3
    bsr rank_two
    move.l d3,d0
    swap d0
    andi.l #65535,d0
    divu #60,d0
    move.l d0,d3
    bsr rank_two
    move.l d3,d0
    swap d0
    mulu #100,d0
    divu #60,d0
    bsr rank_two
    lea 240(a2),a2
    lea 10(a3),a3
    addq.w #1,d7
    cmpi.w #7,d7
    bcs rank_line
    lea RANK_BUFFER,a0
    rts

rank_two:
    andi.l #65535,d0
    divu #10,d0
    addi.w #RANK_DIGITS,d0
    move.w d0,(a4)
    swap d0
    addi.w #RANK_DIGITS,d0
    move.w d0,8(a4)
    lea 24(a4),a4
    rts
