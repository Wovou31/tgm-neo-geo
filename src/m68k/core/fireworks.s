; Shared effects for solo and versus celebrations.

firecrackers_win:
    dc.b 57,57,57,57,58,58,59,59

empty_pairs:
    lea MG_PAIRS,a0
    moveq #9,d0

pair_empty_pairs:
    clr.l (a0)+
    dbra d0,pair_empty_pairs
    rts

assign_pair:
    lea MG_PAIRS,a0
    moveq #-1,d4
    moveq #19,d3

pair_lookup:
    move.w (a0)+,d1
    cmp.w d5,d1
    bhi pair_occupied
    cmp.w d4,d1
    ble pair_occupied
    move.w d1,d4
    move.w d3,d7
    move.l a0,a1

pair_occupied:
    dbra d3,pair_lookup
    addi.w #65,d5
    move.w d5,-2(a1)
    move.w MG_LAST,d1
    move.w d7,MG_LAST
    rts
