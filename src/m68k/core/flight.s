; Release the matrix and move sprites after a round.

spin_keep:
    move.w FLASH(a5),d0
    lea SPIN_PHASE,a0
    move.b (a0,d0.w),MG_LUT
    rts

spin_descend:
    cmpi.w #203,SESSION
    bne.s spin_face
    lea $400000+29*32+4,a2
    jsr MG_REDUCED+24

spin_face:
    lea $101000,a5
    move.w SESSION,d0
    subi.w #203,d0
    add.w d0,d0
    lea SPIN_PHASE+1408,a0
    adda.w d0,a0
    moveq #0,d1
    move.b (a0)+,d1
    add.b MG_LUT,d1
    lsl.w #2,d1
    lea SPIN_PHASE+384,a2
    adda.w d1,a2
    move.w (a2)+,FLASH(a5)
    moveq #0,d0
    move.b (a0),d0
    move.w (a2),d1
    muls d0,d1
    lsr.l #7,d1
    move.w d1,MG_LUT+2
    lsl.w #7,d0
    move.w d0,MG_LUT+4
    lea DATA,a1
    move.w #$7046,d7
    jsr projection
    move.w #$7046,d7
    jsr verdict_ranks
    lea DATA,a1
    lea $101000,a6
    jsr stacks_projected
    move.w #1,INC
    move.w #PROJ1,d5
    jsr verdict_gray
    move.w #6,$2ffff0
    moveq #1,d0
    rts

spin_shift:
    move.w d0,d2
    addq.w #1,d2
    add.w d2,d2
    lea (a2,d2.w),a0
    move.w MG_LUT+2,d7
    moveq #0,d3

spin_ycoord:
    move.w (a0)+,d2
    lsr.w #7,d2
    subi.w #49,d2
    muls d7,d2
    add.w MG_LUT+4,d2
    neg.w d2
    andi.w #$ff80,d2
    add.w (a2)+,d2
    cmpi.w #7,d3
    bcs.s spin_show
    cmpi.w #10,d3
    bcc.s spin_show
    moveq #0,d2

spin_show:
    addq.w #1,d3
    move.w d2,(a1)
    dbra d0,spin_ycoord
    rts

burst_solo:
    lea BURST_A,a0
    cmpi.w #32,d3
    bcs.s burst_address
    subi.w #32,d3
    lea BURST_B,a0
    cmpi.w #21,d3
    bcs.s burst_address
    subi.w #21,d3
    lea BURST_C,a0

burst_address:
    mulu #240,d3
    adda.w d3,a0
    move.w d6,d0
    move.w #64,d1
    move.w #(496-34)*128+10,d2
    jsr ANIM_BRAVO+8
    moveq #11,d2

burst_strip:
    move.w d0,ADDR
    moveq #9,d3

burst_cell:
    move.w (a0)+,d1
    bpl.s burst_core
    move.w d1,(a1)
    move.w #241*256+64,(a1)
    bra.s burst_next

burst_core:
    ori.w #$8000,d1
    move.w d1,(a1)
    move.w #242*256+64,(a1)

burst_next:
    dbra d3,burst_cell
    addi.w #64,d0
    dbra d2,burst_strip
    rts
