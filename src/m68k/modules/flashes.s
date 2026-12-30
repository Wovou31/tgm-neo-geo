; Update versus flashes after the field has been rendered.

lea DATA,a1
    move.w #1,INC
    move.w COUNTIN,d0
    cmpi.w #98,d0
    beq flash_setup
    cmpi.w #62,d0
    beq flash_restore_local
    cmpi.w #28,d0
    bhi flash_return
    cmpi.w #15,d0
    bcs flash_return
    moveq #47,d1
    sub.w d0,d1
    moveq #16,d4
    lea MG_GO_ZOOM,a3

flash_ink:
    lsl.w #2,d1
    lea MG_FLASH_EDGE,a0
    adda.w d1,a0
    moveq #0,d6
    move.b (a0)+,d6
    moveq #0,d5
    move.b (a0)+,d5
    moveq #0,d7
    move.b (a0)+,d7
    lsl.w #8,d7
    moveq #0,d2
    move.b (a0)+,d2
    lsl.w #5,d2
    lea MG_FLASH_TONES,a0
    adda.w d2,a0
    lea $400000+247*32,a2
    moveq #7,d0

flash_tints:
    move.l (a0)+,(a2)+
    dbra d0,flash_tints
    move.w #2,INC
    cmp.w d5,d6
    beq flash_return

flash_columns:
    move.w d4,d3
    add.w d6,d3
    bsr flash_column
    move.w d4,d3
    sub.w d6,d3
    subq.w #1,d3
    bsr flash_column
    addq.w #1,d6
    cmp.w d5,d6
    bcs flash_columns

flash_return:
    rts

flash_column:
    move.w d3,d2
    lsl.w #6,d2
    addi.w #(PROJ2+40)*64+1,d2
    move.w d2,ADDR
    move.l a3,a0

flash_go:
    mulu #12,d3
    adda.w d3,a0
    moveq #11,d1

flash_open:
    move.w d7,d0
    addi.w #MG_GO_BANK,d0
    tst.b (a0)+
    bpl flash_same
    addi.w #MG_END_GO_BANK-MG_GO_BANK,d0

flash_same:
    move.w d0,(a1)
    dbra d1,flash_open
    rts

flash_setup:
    move.w #PROJ1*64,d1
    lea MOVING1+64,a0
    bsr flash_group
    lea MOVING2+64,a0
    bsr flash_group
    move.w #$8400+PROJ1,ADDR
    move.w #16*128,d0
    bsr flash_x
    move.w #80*128,(a1)
    move.w #224*128,d0
    bsr flash_x
    move.w #286*128,(a1)
    move.w #$8000+PROJ1,ADDR
    move.w #$fff,d0
    bsr flash_ten
    move.w #$8200+PROJ1,ADDR
    move.w #(496-32)*128+10,d0
    bra flash_ten

flash_group:
    moveq #4,d2

flash_strip:
    move.w d1,ADDR
    moveq #19,d0

flash_tile:
    move.w (a0)+,(a1)
    dbra d0,flash_tile
    addi.w #64,d1
    adda.w #16,a0
    dbra d2,flash_strip
    rts

flash_x:
    moveq #3,d1

flash_place:
    move.w d0,(a1)
    addi.w #16*128,d0
    dbra d1,flash_place
    rts

flash_ten:
    moveq #9,d1

flash_width:
    move.w d0,(a1)
    dbra d1,flash_width
    rts

flash_restore_local:
    move.w #$8200+PROJ1,ADDR
    moveq #0,d0
    bsr flash_ten
    lea MOVING_PAL,a0
    lea $400000+157*32,a2
    move.w #687,d0

flash_restore:
    move.l (a0)+,(a2)+
    dbra d0,flash_restore
    rts
