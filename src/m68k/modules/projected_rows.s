; Select the row projection for SPIN and PRESS.

; @timing fixed
    bra ranks_projected
    bra rank_unchanged
; @timing relax

ranks_projected:
    move.l a5,d0
    eori.w #$800,d0
    move.l d0,a2
    move.w VIEW(a5),d1
    cmp.w VIEW(a2),d1
    bne new_view
    cmpi.w #110,PH(a5)
    bhi new_view
    move.l a5,d1
    sub.l d1,d0
    move.l d0,a3
    lea ROW+674(a5),a0
    lea ROW+674(a2),a2
    moveq #0,d1
    moveq #20,d6

rank_next_line:
    add.l d1,d1
    moveq #4,d4

rank_compare:
    move.l (a0)+,d0
    cmp.l (a2)+,d0
    beq rank_pair
    ori.w #1,d1

rank_pair:
    dbra d4,rank_compare
    lea -52(a0),a0
    lea -52(a2),a2
    dbra d6,rank_next_line
    jmp extend_occupancy

new_view:
    moveq #0,d0
    move.l d0,a3
    jmp occupancy_linear

rank_unchanged:
    move.l a3,d0
    beq rank_without_block
    lea (a4,d0.w),a1
    move.l (a1),(a4)
    move.l 80(a1),80(a4)
    move.l 160(a1),160(a4)
    move.l 240(a1),240(a4)
    move.l 320(a1),320(a4)
    move.l 400(a1),400(a4)
    move.l 480(a1),480(a4)
    move.l 560(a1),560(a4)
    move.l 640(a1),640(a4)
    move.l 720(a1),720(a4)
    rts

rank_without_block:
    move.l d0,(a4)
    move.l d0,80(a4)
    move.l d0,160(a4)
    move.l d0,240(a4)
    move.l d0,320(a4)
    move.l d0,400(a4)
    move.l d0,480(a4)
    move.l d0,560(a4)
    move.l d0,640(a4)
    move.l d0,720(a4)
    rts
