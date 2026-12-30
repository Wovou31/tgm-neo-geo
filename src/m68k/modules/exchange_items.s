; Keep item metadata attached to its field through an exchange.

record_icon:
    move.l (a1),a3
    move.l a3,d3
    beq end_rating
    move.w (a0),d3
    andi.w #$1f0,d3
    lsr.w #1,d3
    subq.w #8,d3
    cmpi.w #136,d3
    bhi end_rating
    move.w d0,d4
    andi.w #3,d4
    add.w d4,d4
    add.w d4,d3
    move.w (a0),d4
    andi.w #15,d4
    subq.w #2,d4
    cmpi.w #6,d4
    bhi end_rating
    mulu #696,d4
    move.l a4,a0
    move.l a2,-(a7)

item_line:
    cmpi.w #16,d7
    bcc end_item_line
    move.l (a3)+,a2
    move.l a2,d5
    beq end_item_line
    move.l a0,(a5)+
    move.w (a2,d3.w),(a5)+
    move.l (a3)+,a2
    adda.w d4,a2
    move.l a2,(a5)+
    addq.w #4,a0
    addq.w #1,d7
    bra item_line

end_item_line:
    move.l (a7)+,a2

end_rating:
    rts

reserve_icons:
    clr.w $6540(a6)
    tst.w d7
    beq end_rating
    lea $6600(a6),a3
    move.l a3,a0
    moveq #63,d0

cleared_ink:
    clr.l (a0)+
    dbra d0,cleared_ink
    lea $6002(a6),a0
    moveq #0,d0
    moveq #1,d1
    move.w #319,d2

colors_occupied:
    move.b (a0),d0
    move.b d1,(a3,d0.w)
    addq.w #4,a0
    dbra d2,colors_occupied
    cmpi.w #70,d6
    bne pick_inks
    move.b #1,245(a3)
    move.w #-1,246(a3)
    move.b #1,248(a3)

pick_inks:
    lea FREE_EXCHANGE,a0
    lea $6542(a6),a5
    subq.w #1,d7

palette_free:
    move.b (a0)+,d0
    beq end_rating
    tst.b (a3,d0.w)
    bne palette_free
    move.l (a5),a1
    move.w 4(a5),(a1)+
    move.b d0,(a1)
    move.w d0,d2
    lsl.w #5,d2
    move.w d2,(a5)
    adda.w #10,a5
    addq.w #1,$6540(a6)
    dbra d7,palette_free
    rts

tones_icons:
    move.w $6540(a6),d7
    beq end_rating
    addq.l #1,d0
    divu #29,d0
    swap d0
    mulu #24,d0
    lea $6542(a6),a5
    lea $400002,a4
    subq.w #1,d7

cycle_icon:
    move.w (a5),d1
    lea (a4,d1.w),a3
    move.l 6(a5),a0
    adda.w d0,a0
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    adda.w #10,a5
    dbra d7,cycle_icon
    rts
