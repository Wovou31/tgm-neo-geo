; Update the winner halo and its component palettes.

volley_tints:
    lea MG_REFLECTIONS,a0
    move.w 6(a4),d0
    moveq #0,d4
    move.b (a0,d0.w),d4
    adda.w #64,a0
    move.w d3,d0
    lsr.w #3,d0
    mulu #30,d0
    adda.w d0,a0
    move.w d4,d0
    andi.w #3,d0
    mulu #10,d0
    move.l a0,a3
    adda.w d0,a3
    move.w d4,d0
    lsr.w #2,d0
    andi.w #3,d0
    mulu #10,d0
    move.l a0,a5
    adda.w d0,a5
    lsr.w #4,d4
    mulu #10,d4
    adda.w d4,a0
    addq.l #2,a2
    moveq #9,d4

volley_rgb:
    moveq #0,d0
    move.b (a3)+,d0
    lsl.w #4,d0
    moveq #0,d1
    move.b (a5)+,d1
    or.w d1,d0
    lsl.w #4,d0
    move.b (a0)+,d1
    or.w d1,d0
    addq.w #1,d0
    move.w d0,(a2)+
    dbra d4,volley_rgb
    lea MG_RAYS_TONES,a0
    moveq #0,d0
    move.w d3,d0
    divu #5,d0
    mulu #10,d0
    adda.w d0,a0
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.w (a0)+,(a2)+
    rts

volley_well:
    move.w d6,-(a7)
    moveq #16,d4
    cmpi.w #1,MG_CONTINUE
    beq volley_left
    move.w #221,d4

volley_left:
    move.w 2(a4),d3
    sub.w d4,d3
    sub.w 2(a2),d3
    move.w 2(a2),d5
    lsr.w #2,d5
    moveq #7,d2

volley_strip:
    move.w d3,d0
    add.w d5,d3
    tst.w d0
    bpl volley_inside
    moveq #0,d0

volley_inside:
    move.w d3,d1
    cmpi.w #82,d1
    ble volley_right
    moveq #82,d1

volley_right:
    sub.w d0,d1
    ble volley_cutoff
    subq.w #1,d1
    lsl.w #8,d1
    move.b 1(a2),d1
    add.w d4,d0
    lsl.w #7,d0
    addi.w #$8000,d6
    move.w d6,ADDR
    move.w d1,(a1)
    addi.w #$400,d6
    move.w d6,ADDR
    move.w d0,(a1)
    subi.w #$200,d6
    move.w d6,ADDR
    move.w #503,d0
    sub.w 4(a4),d0
    add.w 2(a2),d0
    lsl.w #7,d0
    add.w 4(a2),d0
    move.w d0,(a1)
    subi.w #$8200,d6
    tst.w (a2)
    bpl volley_card_known
    move.w d6,d1
    lsl.w #6,d1
    move.w d1,ADDR
    move.w d2,-(a7)
    move.w d3,-(a7)
    move.w d5,d3
    lsr.w #1,d3
    add.w 4(a4),d3
    sub.w 2(a2),d3
    subi.w #38,d3
    moveq #7,d2

volley_cell:
    cmpi.w #163,d3
    bcc volley_transparent
    move.w (a0)+,d0
    move.w (a0)+,d1
    or.w d7,d1
    bra volley_visible

volley_transparent:
    addq.l #4,a0
    moveq #0,d0
    moveq #0,d1

volley_visible:
    move.w d0,(a1)
    move.w d1,(a1)
    add.w d5,d3
    dbra d2,volley_cell
    move.w (a7)+,d3
    move.w (a7)+,d2
    bra volley_after

volley_cutoff:
    move.w d6,d0
    addi.w #$8200,d0
    move.w d0,ADDR
    move.w #0,(a1)

volley_card_known:
    adda.w #32,a0

volley_after:
    addq.w #1,d6
    dbra d2,volley_strip
    move.w (a7)+,d6
    adda.w #6,a2
    rts

volley_backdrop:
    moveq #0,d7
    cmpi.w #1,MG_CONTINUE
    beq volley_zone
    moveq #9,d7

volley_zone:
    jsr verdict_backdrop
    beq volley_complete
    move.w d7,d0
    mulu #224,d0
    adda.w d0,a0
    adda.w d0,a2

volley_piece:
    move.w d7,d6
    lsl.w #4,d6
    addq.w #8,d6
    moveq #23,d5

volley_surface:
    lea MG_FIRE,a4
    moveq #0,d4
    moveq #2,d3

volley_reach:
    move.w (a4),d0
    beq volley_other
    cmpi.w #60,d0
    bhi volley_other
    move.w d6,d1
    sub.w 2(a4),d1
    bpl volley_dx
    neg.w d1

volley_dx:
    cmp.w d0,d1
    bcc volley_other
    move.w d5,d2
    sub.w 4(a4),d2
    bpl volley_dy
    neg.w d2

volley_dy:
    cmp.w d1,d2
    bcs volley_horizontal
    lsr.w #1,d1
    bra volley_diagonal

volley_horizontal:
    lsr.w #1,d2

volley_diagonal:
    sub.w d1,d0
    sub.w d2,d0
    ble volley_other
    cmp.w d4,d0
    bls volley_other
    move.w d0,d4

volley_other:
    addq.l #8,a4
    dbra d3,volley_reach
    addq.w #3,d4
    lsr.w #3,d4
    cmp.w (a2),d4
    beq volley_without_transition
    tst.w d4
    bne volley_add
    moveq #7,d3

volley_restore:
    move.l (a0)+,(a2)+
    dbra d3,volley_restore
    bra volley_continue

volley_add:
    move.l a2,a3
    move.w d4,-(a7)
    mulu #$111,d4
    move.w d4,d0
    swap d4
    move.w d0,d4
    moveq #7,d3

volley_pair:
    move.l (a0)+,d0
    move.l d0,d1
    andi.l #$08880888,d1
    eor.l d1,d0
    add.l d4,d0
    move.l d1,d2
    and.l d0,d2
    eor.l d1,d0
    move.l d2,d1
    add.l d2,d2
    lsr.l #3,d1
    sub.l d1,d2
    or.l d2,d0
    move.l d0,(a2)+
    dbra d3,volley_pair
    move.w (a7)+,(a3)
    bra volley_continue

volley_without_transition:
    adda.w #32,a0
    adda.w #32,a2

volley_continue:
    addi.w #32,d5
    cmpi.w #247,d5
    bcs volley_surface
    cmpi.w #19,d7
    beq volley_complete
    cmpi.w #10,d7
    bne volley_strip_next
    cmpi.w #1,MG_CONTINUE
    beq volley_complete

volley_strip_next:
    tst.w d7
    beq volley_jump
    cmpi.w #13,d7
    bne volley_strip_near

volley_jump:
    addq.w #6,d7
    bra volley_zone

volley_strip_near:
    addq.w #1,d7
    bra volley_piece

volley_complete:
    rts

volley_trails:
    lea $400000+250*32+22,a3
    move.l #$0acf0bdf,(a3)+
    move.l #$0eff0dca,(a3)+
    move.w #$0fed,(a3)
    move.w d2,d5
    lsr.w #8,d5
    addq.w #1,d5
    move.w d6,d1
    lsl.w #6,d1
    move.w 2(a4),d6
    sub.w d3,d6
    subi.w #16,d6
    cmpi.w #1,MG_CONTINUE
    beq volley_xcoord
    subi.w #204,d6

volley_xcoord:
    move.w d5,d2
    lsr.w #1,d2
    add.w d2,d6
    sub.w d3,d2
    add.w 4(a4),d2
    subi.w #38,d2
    moveq #60,d3
    sub.w (a4),d3
    lsr.w #2,d3
    add.w d3,d2

volley_radius:
    move.w d1,ADDR
    move.w d1,-(a7)
    move.w d2,-(a7)
    cmpi.w #82,d6
    bcs volley_sky
    move.w #256,d2

volley_sky:
    moveq #9,d3

volley_chunk:
    move.w (a0)+,d1
    move.w (a0)+,d0
    move.w d0,-(a7)
    lsr.w #8,d0
    cmp.w (a4),d0
    bcs volley_lit
    addq.l #2,a7
    moveq #0,d1
    moveq #0,d0
    bra volley_write

volley_lit:
    move.w (a7)+,d0
    andi.w #255,d0
    cmpi.w #163,d2
    bcc volley_light
    or.w d7,d0
    bra volley_write

volley_light:
    ori.w #250*256,d0

volley_write:
    move.w d1,(a1)
    move.w d0,(a1)
    add.w d5,d2
    dbra d3,volley_chunk
    move.w (a7)+,d2
    move.w (a7)+,d1
    add.w d5,d6
    addi.w #64,d1
    dbra d4,volley_radius
    rts

volley_first_plan:
    cmpi.w #202,SESSION
    beq volley_sort
    bhi volley_return
    cmpi.w #7,SESSION
    bhi volley_return
    cmpi.w #6,SESSION
    bcs volley_return
    lea $101000,a5
    lea COORD_LEFT,a0
    move.w #$8200+BLOCKS1,d1
    cmpi.w #1,MG_CONTINUE
    beq volley_order
    adda.w #1024,a5
    lea COORD_RIGHT,a0
    move.w #$8200+BLOCKS2,d1

volley_order:
    cmpi.w #20,PH(a5)
    bne volley_return
    tst.w VIEW(a5)
    bne volley_return
    cmpi.w #6,SESSION
    beq volley_load
    move.w d1,ADDR
    bsr volley_remove
    move.w #$8000+PROJ2+68,ADDR
    moveq #19,d0

volley_normal:
    move.w #$fff,(a1)
    dbra d0,volley_normal
    move.w #$8400+PROJ2+68,ADDR
    bsr volley_positions
    adda.w #10,a0
    move.w #$8200+PROJ2+68,ADDR
    adda.w #$2000,a5
    moveq #19,d0

volley_column:
    move.w (a0)+,d1
    move.l a5,a3
    moveq #9,d2

volley_lookup:
    tst.w (a3)
    bne volley_loaded
    addq.l #4,a3
    dbra d2,volley_lookup
    moveq #0,d1

volley_loaded:
    move.w d1,(a1)
    adda.w #40,a5
    dbra d0,volley_column
    rts

volley_load:
    move.w #(PROJ2+68)*64,d5
    jsr selection_grid
    move.w #1,INC
    rts

volley_positions:
    moveq #19,d0

volley_place_grid:
    move.w (a0)+,(a1)
    dbra d0,volley_place_grid
    rts

volley_sort:
    move.w #$8200+PROJ2+68,ADDR

volley_remove:
    moveq #19,d0
    moveq #0,d1

volley_obscure:
    move.w d1,(a1)
    dbra d0,volley_obscure

volley_return:
    rts
