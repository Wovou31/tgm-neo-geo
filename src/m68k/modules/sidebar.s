; Mask the edge of a projected field.

lea MG_FLANKS,a0
    tst.w d5
    bmi flank_table
    adda.w #81,a0

flank_table:
    move.w SESSION,d0
    subi.w #203,d0
    mulu #3,d0
    adda.w d0,a0
    moveq #0,d4
    move.b (a0)+,d4
    btst #7,d4
    beq flank_face
    andi.w #127,d4
    lea MG_TONE_BACK,a2
    lea $400000+249*32,a3
    moveq #7,d0

flank_tones:
    move.l (a2)+,(a3)+
    dbra d0,flank_tones

flank_face:
    move.w #BLOCKS2+20,d1
    moveq #0,d2
    moveq #0,d0
    tst.w d4
    beq flank_return
    lsl.w #8,d4
    subq.w #1,d4
    move.b (a0)+,d0
    add.w d5,d0
    lsl.w #7,d0
    move.b (a0)+,d2
    neg.w d2
    addi.w #503,d2
    lsl.w #7,d2
    addi.w #11,d2

flank_return:
    rts
