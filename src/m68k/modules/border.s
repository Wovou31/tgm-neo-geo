; Pad the tile column for the sprite shrinker.

move.w d6,d1
    lsl.w #6,d1
    addi.w #20,d1
    moveq #19,d3
    moveq #0,d0

border_end:
    move.w d1,ADDR
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    addi.w #64,d1
    dbra d3,border_end
    move.w #(BLOCKS2+20)*64,ADDR
    moveq #10,d3

border_black:
    move.w #MG_SLICE,(a1)
    move.w #249*256+MG_SLICE_BANK,(a1)
    dbra d3,border_black
    rts
