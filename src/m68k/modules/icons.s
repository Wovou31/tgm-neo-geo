; Resolve icon slots independently of the visible ROM bank.

index_icon:
    move.l a2,-(a7)
    lea INDICES_ICON,a2
    lsl.w #2,d0
    move.l (a2,d0.w),d0
    move.w (a3,d0.w),d0
    swap d0
    move.l (a7)+,a2
    rts
    org $62020

occupancy:
    bsr occupancy_visible
    bra pack

occupancy_linear:
    lea ROW+674(a5),a0
    moveq #0,d1
    moveq #20,d6

read_line:
    move.l (a0)+,d0
    or.l (a0)+,d0
    or.l (a0)+,d0
    or.l (a0)+,d0
    or.l (a0),d0
    neg.l d0
    addx.l d1,d1
    adda.w #-48,a0
    dbra d6,read_line

extend_occupancy:
    move.l d1,d0
    lsr.l #1,d0
    or.l d1,d0
    add.l d1,d1
    or.l d0,d1
    ori.w #1,d1
    rts

pack:
    lea PARITIES,a0
    move.w d1,d0
    andi.w #1023,d0
    lsl.w #2,d0
    move.l (a0,d0.w),d0
    lsr.l #8,d1
    andi.w #4092,d1
    move.l (a0,d1.w),d1
    lsl.l #5,d1
    or.l d0,d1
    rts

occupancy_visible:
    lea ROW+674(a5),a0
    moveq #0,d1
    moveq #20,d6

read_visible:
    move.l (a0)+,d0
    or.l (a0)+,d0
    or.l (a0)+,d0
    or.l (a0)+,d0
    or.l (a0),d0
    andi.l #$00ff00ff,d0
    neg.l d0
    addx.l d1,d1
    adda.w #-48,a0
    dbra d6,read_visible
    bra extend_occupancy
