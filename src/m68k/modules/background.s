; Switch the solo backdrop in strips between sections.

section_new:
    jsr op_section
    cmp.w BACKDROP_ACTIVE,d0
    beq section_ok
    tst.w d0
    beq section_ok
    cmpi.w #9,d0
    bhi section_ok
    move.w d0,BACKDROP_ACTIVE
    subq.w #1,d0
    mulu #6440,d0
    addi.l #PALETTES_BACKGROUNDS,d0
    move.l d0,a0
    lea DATA,a1
    move.w #1,INC
    move.w #$8200+BACKDROP,ADDR
    moveq #COUNT_BACKDROP-1,d1
    moveq #0,d0

section_bottom:
    move.w d0,(a1)
    dbra d1,section_bottom
    move.w #139,d1

section_tile:
    move.l (a0)+,a2
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.w (a0)+,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    dbra d1,section_tile
    cmpi.w #5,BACKDROP_ACTIVE
    bcs section_finished
    lea OR20G,a0
    lea $401fe2,a2
    moveq #12,d0

section_or:
    move.w (a0)+,(a2)+
    dbra d0,section_or

section_finished:
    move.w #32,INC

section_ok:
    rts
