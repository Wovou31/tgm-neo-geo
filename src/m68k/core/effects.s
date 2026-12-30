; Item dispatch and duration counters for the two wells.

effects:
    lea J1,a5
    bsr animate_gauge
    lea J2,a5
    bsr animate_gauge
    addq.l #1,ELAPSED
    tst.w J1+END_NEGA
    beq end_nega_right
    subq.w #1,J1+END_NEGA

end_nega_right:
    tst.w J2+END_NEGA
    beq handle_items
    subq.w #1,J2+END_NEGA

handle_items:
    lea J1,a5
    bsr item
    lea J2,a5

item:
    move.l FOE(a5),a4
    tst.w ACTIVE(a5)
    bne animation
    tst.w WAITING(a5)
    beq do_return
    tst.w STUN(a5)
    beq item_ready
    tst.w SKIP(a5)
    beq do_return
    move.w QUEUE(a5),d7
    cmpi.w #2,VIEW(a5)
    beq competitors
    cmpi.w #9,VIEW(a5)
    bne do_return

competitors:
    cmpi.w #16,d7
    beq threat
    cmpi.w #2,d7
    beq threat
    cmpi.w #3,d7
    beq threat
    cmpi.w #18,d7
    beq threat
    cmpi.w #9,d7
    bne do_return

item_ready:
    move.w QUEUE(a5),d7
    cmpi.w #15,d7
    beq reserve_fall
    cmpi.w #4,d7
    bcs threat
    cmpi.w #8,d7
    bls fallback

threat:
    tst.w STUN(a4)
    bne do_return
    move.w PH(a4),d1
    cmpi.w #70,d1
    bcs target_line
    cmpi.w #81,d1
    bls do_return

target_line:
    tst.w COUNT(a4)
    beq available
    cmpi.w #40,d1
    bcs available
    cmpi.w #60,d1
    bls do_return

available:
    cmpi.w #17,d7
    bne threat_simple
    tst.w ACTIVE(a4)
    bne do_return
    clr.w END_NEGA(a5)
    move.w #1,STUN(a5)

threat_simple:
    move.w #1,TARGET(a5)
    move.w d7,VIEW(a4)
    clr.w END_NEGA(a4)
    cmpi.w #3,d7
    beq start_item
    cmpi.w #16,d7
    beq start_item
    cmpi.w #18,d7
    beq start_item
    move.w #1,STUN(a4)
    move.w #1,SKIP(a4)
    bra start_item

reserve_fall:
    cmpi.w #15,ACTIVE(a4)
    beq do_return
    cmpi.w #100,PH(a5)
    beq launch_fall
    cmpi.w #6,END_NEGA(a5)
    bne do_return

launch_fall:
    clr.w END_NEGA(a4)
    clr.w END_NEGA(a5)
    bra lock_help

fallback:
    cmpi.w #100,PH(a5)
    bne do_return

lock_help:
    move.w #1,STUN(a5)
    clr.w TARGET(a5)

start_item:
    jsr SO_ITEM
    move.w d7,ACTIVE(a5)
    subq.w #1,WAITING(a5)
    lea QUEUE(a5),a0
    moveq #6,d0

advance_queue:
    move.w 2(a0),(a0)+
    dbra d0,advance_queue
    clr.w (a0)
    clr.w DURATION(a5)
    clr.w ANIM(a5)
    clr.w FXDATA(a5)
    clr.w DEFER(a5)
    clr.w DELAY(a5)
    clr.w HITS(a5)
    move.w d7,d0
    add.w d0,d0
    lea durations,a0
    adda.w d0,a0
    move.w (a0),DURATION(a5)
    move.l a4,a3
    tst.w TARGET(a5)
    bne top_target
    move.l a5,a3

top_target:
    lea ROW+640(a3),a0
    moveq #20,d0

measure_height:
    lea 2(a0),a1
    moveq #9,d1

measure_col:
    tst.w (a1)+
    bne height_ok
    dbra d1,measure_col
    adda.w #-32,a0
    subq.w #1,d0
    bne measure_height

height_ok:
    move.w d0,FXHEIGHT(a5)
    bne height_non_null
    cmpi.w #4,d7
    beq cut_empty
    cmpi.w #5,d7
    bne height_non_null

cut_empty:
    move.w #2,DURATION(a5)
    rts

height_non_null:
    cmpi.w #9,d7
    bne height_nega_test
    move.w d0,CONSTR(a4)
    bne do_return
    move.w #161,DURATION(a5)
    rts

height_nega_test:
    cmpi.w #2,d7
    bne duration_pair
    tst.w d0
    bne height_nega
    move.w #51,DURATION(a5)
    rts

height_nega:
    mulu #12,d0
    addi.w #106,d0
    move.w d0,DURATION(a5)
    rts

duration_pair:
    cmpi.w #8,d7
    bne crosshair
    cmpi.w #2,d0
    bcc pair_ok
    move.w #1,DURATION(a5)
    rts

pair_ok:
    addq.w #1,d0
    lsr.w #1,d0
    lsl.w #3,d0
    addi.w #83,d0
    move.w d0,DURATION(a5)
    rts

crosshair:
    cmpi.w #1,d7
    bne other_crosshair
    move.l RNGFX,d0
    moveq #31,d3

launch_charge:
    bsr generate
    dbra d3,launch_charge
    move.l d0,RNGFX
    rts

other_crosshair:
    cmpi.w #10,d7
    beq empty_impacts
    cmpi.w #12,d7
    bne do_return
    move.w XX(a4),d0
    addq.w #1,d0
    cmpi.w #2,PI(a4)
    bne cabinet_laser
    btst #0,RT+1(a4)
    beq cabinet_laser
    addq.w #1,d0

cabinet_laser:
    cmpi.w #10,d0
    bls laser_ok
    moveq #10,d0

laser_ok:
    add.w d0,d0
    move.w d0,FXDATA(a5)
    move.w d0,CONSTR(a4)

empty_impacts:
    bsr impacts_target
    moveq #19,d0

clear_impacts:
    clr.l (a1)+
    dbra d0,clear_impacts
    rts

durations:
    dc.w 0,112,106,375,133,134,121,121,99,182,153,62,250,65000,65000,65000,302,120,503

animation:
    addq.w #1,ANIM(a5)
    move.w ANIM(a5),d6
    move.w ACTIVE(a5),d7
    tst.w TARGET(a5)
    beq tick_item
    move.w d6,FLASH(a4)

tick_item:
    jsr SO_PHASE
    cmp.w DURATION(a5),d6
    bcc finish
    cmpi.w #1,d7
    beq big_piece
    cmpi.w #2,d7
    beq inversion
    cmpi.w #4,d7
    beq half
    cmpi.w #5,d7
    beq half
    cmpi.w #6,d7
    beq align
    cmpi.w #7,d7
    beq align
    cmpi.w #8,d7
    beq pairs
    cmpi.w #9,d7
    beq half_turn
    cmpi.w #10,d7
    beq lead
    cmpi.w #11,d7
    beq hard
    cmpi.w #12,d7
    beq radius
    cmpi.w #13,d7
    beq spinner
    cmpi.w #14,d7
    beq mutation
    cmpi.w #15,d7
    beq gravity
    cmpi.w #17,d7
    beq exchange
    rts

finish:
    tst.w TARGET(a5)
    beq unlocked_help
    cmpi.w #13,d7
    beq end_series
    cmpi.w #14,d7
    bne end_without_morph

end_series:
    move.w #14,FXDATA(a5)
    bra fade_shared

end_without_morph:
    clr.w STUN(a4)
    cmpi.w #17,d7
    bne fade_target
    move.w #6,END_NEGA(a5)
    bra fade_shared

fade_target:
    cmpi.w #1,d7
    beq fade_shared
    cmpi.w #11,d7
    beq fade_shared
    cmpi.w #2,d7
    beq fade_shared
    cmpi.w #14,d7
    beq fade_shared
    cmpi.w #16,d7
    bne end_special

fade_shared:
    move.w #6,END_NEGA(a4)

end_special:
    clr.w VIEW(a4)
    clr.w FLASH(a4)
    clr.w ROLL(a4)
    cmpi.w #17,d7
    bne end_item

unlocked_help:
    clr.w STUN(a5)
    cmpi.w #4,d7
    bcs end_item
    cmpi.w #8,d7
    bhi help_long
    move.w #7,FXDATA(a5)
    move.w #6,END_NEGA(a5)
    bra end_item

help_long:
    cmpi.w #15,d7
    bne end_item
    move.w #6,END_NEGA(a5)
    move.w #6,END_NEGA(a4)

end_item:
    clr.w ACTIVE(a5)
    clr.w TARGET(a5)
    rts

big_piece:
    cmpi.w #60,d6
    bne do_return
    move.w #$250,RESERVED(a4)
    rts

hard:
    cmpi.w #60,d6
    bne do_return
    move.w #$220,RESERVED(a4)
    rts

spinner:
    cmpi.w #60,d6
    bcs do_return
    move.w #$210,d3
    cmpi.w #60,d6
    beq started_series
    bra continue_series

mutation:
    cmpi.w #50,d6
    bcs do_return
    cmpi.w #50,d6
    bne mutation_next
    move.l RNGFX,d0
    bsr generate
    move.l d0,RNGFX
    move.w #$240,d3
    bra started_series

mutation_next:
    tst.w DEFER(a5)
    bne finish
    cmpi.w #3,HITS(a5)
    bcs draw_shape
    tst.w RESERVED(a4)
    bne draw_shape
    cmpi.w #100,PH(a4)
    bne draw_shape
    move.w #1,DEFER(a5)
    rts

draw_shape:
    move.l RNGFX,d0
    bsr generate
    move.l d0,RNGFX
    swap d0
    andi.l #32767,d0
    divu #6,d0
    swap d0
    addq.w #2,d0
    cmp.w PI(a4),d0
    bne morph_ok
    moveq #8,d0

morph_ok:
    move.w d0,MORPH(a4)
    move.w #$240,d3
    bra continue_series

started_series:
    move.w d3,RESERVED(a4)
    clr.w STUN(a4)
    move.w #1,HITS(a5)
    rts

continue_series:
    tst.w DEFER(a5)
    bne finish
    cmpi.w #3,HITS(a5)
    bcs wait_piece
    tst.w RESERVED(a4)
    bne rotation_forced
    cmpi.w #100,PH(a4)
    bne rotation_forced
    move.w #1,DEFER(a5)
    rts

wait_piece:
    tst.w RESERVED(a4)
    bne rotation_forced
    addq.w #1,HITS(a5)
    move.w d3,RESERVED(a4)
    clr.w DELAY(a5)

rotation_forced:
    cmpi.w #13,d7
    bne do_return
    addq.w #1,DELAY(a5)
    cmpi.w #30,DELAY(a5)
    bcs do_return
    clr.w DELAY(a5)
    move.w #1,ROLL(a4)
    rts

inversion:
    subi.w #52,d6
    bcs do_return
    move.w FXHEIGHT(a5),d1
    beq do_return
    lsl.w #2,d1
    addq.w #1,d1
    andi.l #65535,d6
    divu d1,d6
    move.w d6,d4
    cmpi.w #3,d4
    bcc do_return
    swap d6
    move.w d6,d0
    andi.w #3,d0
    bne do_return
    lsr.w #2,d6
    cmp.w FXHEIGHT(a5),d6
    bcc do_return
    move.w d6,d2
    addq.w #1,d2
    andi.l #65535,d2
    divu #7,d2
    swap d2
    addq.w #2,d2
    mulu #4097,d2
    lsl.w #5,d6
    lea ROW+34(a4),a0
    adda.w d6,a0
    moveq #9,d1
    move.l a0,a1

inv_check:
    tst.w (a1)+
    bne inv_run
    dbra d1,inv_check
    rts

inv_run:
    moveq #9,d1

inv_cell:
    move.w (a0),d0
    btst #10,d0
    bne inv_next
    cmpi.w #2,d4
    bne inv_phase
    cmpi.w #$1001,d0
    bne inv_next
    move.w d2,(a0)
    bra inv_next

inv_phase:
    tst.w d0
    beq inv_blank
    tst.w d4
    beq inv_white
    clr.w (a0)
    bra inv_next

inv_blank:
    tst.w d4
    beq inv_next

inv_white:
    move.w #$1001,(a0)

inv_next:
    addq.w #2,a0
    dbra d1,inv_cell
    rts

half_turn:
    cmpi.w #110,d6
    beq raise_stack
    cmpi.w #131,d6
    bne do_return
    lea ROW+34(a4),a0
    lea ROW+660(a4),a1
    moveq #9,d0

half_y:
    moveq #9,d1

half_x:
    move.w (a0),d2
    move.w (a1),(a0)+
    move.w d2,(a1)
    subq.w #2,a1
    dbra d1,half_x
    adda.w #12,a0
    adda.w #-12,a1
    dbra d0,half_y
    rts

raise_stack:
    move.w FXHEIGHT(a5),d0
    beq do_return
    move.w d0,d1
    lsl.w #5,d1
    lea ROW+2(a4),a0
    adda.w d1,a0
    lea ROW+642(a4),a1
    cmpi.w #20,d0
    beq do_return

raise_line:
    moveq #4,d1

raise_cell:
    move.l (a0),(a1)+
    clr.l (a0)+
    dbra d1,raise_cell
    adda.w #-52,a0
    adda.w #-52,a1
    subq.w #1,d0
    bne raise_line
    rts

exchange:
    subi.w #52,d6
    bcs do_return
    cmpi.w #18,d6
    bhi do_return
    btst #0,d6
    bne do_return
    lea ROW+34(a5),a0
    lea ROW+34(a4),a1
    adda.w d6,a0
    adda.w d6,a1
    moveq #19,d0

swap:
    move.w (a1),d2
    btst #10,d2
    bne swap_keep
    move.w (a0),(a1)

swap_keep:
    andi.w #$f00f,d2
    move.w d2,(a0)
    adda.w #32,a0
    adda.w #32,a1
    dbra d0,swap
    rts

radius:
    cmpi.w #136,d6
    bcs do_return
    cmpi.w #155,d6
    bhi do_return
    move.w #156,d0
    sub.w d6,d0
    lsl.w #5,d0
    add.w FXDATA(a5),d0
    lea ROW(a4),a0
    adda.w d0,a0
    tst.w (a0)
    beq do_return
    bsr remember_impact
    clr.w (a0)
    moveq #18,d0
    bra sound

lead:
    cmpi.w #51,d6
    bcs do_return
    cmpi.w #101,d6
    bhi do_return
    lea TEMP,a3
    move.l a5,d0
    cmpi.l #J2,d0
    bne lead_go
    lea TEMP+128,a3

lead_go:
    cmpi.w #51,d6
    bne lead_action
    lea ROW+32(a4),a0
    moveq #19,d4

lead_test:
    move.l RNGFX,d0
    bsr generate
    move.l d0,RNGFX
    swap d0
    andi.w #15,d0
    cmpi.w #10,d0
    bcc lead_test
    addq.w #1,d0
    add.w d0,d0
    move.l a0,a1
    adda.w d0,a1
    move.w d0,(a3)+
    move.w (a1),(a3)+
    adda.w #32,a0
    dbra d4,lead_test
    rts

lead_action:
    cmpi.w #81,d6
    bhi lead_clear
    lea ROW+32(a4),a0
    move.w #$7007,d3
    btst #0,d6
    beq lead_flashing
    move.w #$3003,d3

lead_flashing:
    moveq #19,d4

lead_guide:
    move.l a0,a1
    adda.w (a3)+,a1
    move.w (a3)+,d1
    beq lead_pass
    cmpi.w #81,d6
    bne lead_target
    move.w d1,(a1)
    bra lead_pass

lead_target:
    move.w d3,(a1)

lead_pass:
    adda.w #32,a0
    dbra d4,lead_guide
    rts

lead_clear:
    subi.w #82,d6
    move.w d6,d0
    lsl.w #2,d0
    adda.w d0,a3
    lsl.w #5,d6
    lea ROW+32(a4),a0
    adda.w d6,a0
    adda.w (a3),a0
    tst.w (a0)
    beq do_return
    bsr impacts_target
    lsr.w #3,d6
    adda.w d6,a1
    bsr color_fragment
    clr.w (a0)
    rts

half:
    move.w FXHEIGHT(a5),d4
    move.w d4,d3
    lsr.w #1,d3
    sub.w d3,d4
    beq do_return
    cmpi.w #5,d7
    bne top
    cmpi.w #83,d6
    beq cutoff_bottom
    moveq #0,d3

top:
    subi.w #23,d6
    bcs do_return
    btst #0,d6
    bne do_return
    cmpi.w #38,d6
    bhi do_return
    moveq #1,d2
    moveq #32,d1
    cmpi.w #5,d7
    beq cut_direction
    move.w FXHEIGHT(a5),d2
    moveq #-32,d1

cut_direction:
    lea ROW+2(a5),a0
    move.w d2,d3
    lsl.w #5,d3
    adda.w d3,a0
    adda.w d6,a0

cutoff_col:
    tst.w d6
    bmi cutoff_pass
    cmpi.w #18,d6
    bhi cutoff_erase
    tst.w (a0)
    beq cutoff_erase
    btst #2,(a0)
    beq cut_normal
    ori.w #$200,(a0)
    bra cutoff_erase

cut_normal:
    andi.w #$f00f,(a0)
    ori.w #$210,(a0)

cutoff_erase:
    cmpi.w #6,d6
    bcs cutoff_pass
    cmpi.w #24,d6
    bhi cutoff_pass
    clr.w -6(a0)

cutoff_pass:
    btst #0,d2
    beq cut_continue
    subq.w #2,d6
    subq.w #2,a0

cut_continue:
    adda.w d1,a0
    addq.w #1,d2
    subq.w #1,d4
    bne cutoff_col
    rts

cutoff_bottom:
    lea ROW+34(a5),a0
    move.w d4,d0
    lsl.w #5,d0
    move.l a0,a1
    adda.w d0,a1
    moveq #20,d2
    sub.w d4,d2

cutoff_slide:
    moveq #4,d1

cutoff_cell:
    move.l (a1),(a0)+
    clr.l (a1)+
    dbra d1,cutoff_cell
    adda.w #12,a0
    adda.w #12,a1
    subq.w #1,d2
    bne cutoff_slide
    rts

align:
    cmpi.w #70,d6
    beq align_bottom
    cmpi.w #28,d6
    bne do_return
    lea ROW+34(a5),a0
    moveq #2,d3
    moveq #12,d2
    cmpi.w #7,d7
    beq al_left
    adda.w #18,a0
    moveq #-2,d3
    moveq #52,d2

al_left:
    moveq #19,d4

al_line:
    move.l a0,a1
    moveq #9,d1

al_cell:
    move.w (a0),d0
    beq al_hole
    clr.w (a0)
    move.w d0,(a1)
    adda.w d3,a1

al_hole:
    adda.w d3,a0
    dbra d1,al_cell
    adda.w d2,a0
    dbra d4,al_line
    rts

align_bottom:
    moveq #0,d4
    lea ROW+34(a5),a0
    moveq #9,d3

al_col:
    move.l a0,a1
    move.l a0,a2
    moveq #19,d1

al_vertical:
    move.w (a1),d0
    beq al_empty
    move.l a1,d2
    sub.l a2,d2
    or.w d2,d4
    clr.w (a1)
    move.w d0,(a2)
    adda.w #32,a2

al_empty:
    adda.w #32,a1
    dbra d1,al_vertical
    addq.w #2,a0
    dbra d3,al_col
    tst.w d4
    beq.s al_end
    moveq #19,d0
    bra sound

al_end:
    rts

pairs:
    move.w DURATION(a5),d2
    subi.w #51,d2
    cmp.w d2,d6
    beq pairs_descend
    subq.w #1,d6
    cmpi.w #8,d6
    bcs do_return
    move.w d6,d1
    andi.w #7,d1
    bne do_return
    lsr.w #2,d6
    move.w FXHEIGHT(a5),d1
    addq.w #2,d1
    sub.w d6,d1
    ble do_return
    lsl.w #5,d1
    lea ROW+2(a5),a0
    adda.w d1,a0
    moveq #4,d1

pairs_clear:
    clr.l (a0)+
    dbra d1,pairs_clear
    rts

pairs_descend:
    lea ROW+34(a5),a0
    lea ROW+34(a5),a1
    moveq #9,d0
    adda.w #32,a1
    btst #0,FXHEIGHT+1(a5)
    bne pairs_y
    moveq #8,d0
    adda.w #32,a0
    adda.w #32,a1

pairs_y:
    moveq #4,d1

pairs_x:
    move.l (a1),(a0)+
    clr.l (a1)+
    dbra d1,pairs_x
    adda.w #12,a0
    adda.w #44,a1
    dbra d0,pairs_y
    rts

gravity:
    tst.w DEFER(a5)
    bne grav_test
    cmpi.w #49,d6
    bcs do_return
    tst.w DELAY(a5)
    beq grav_top
    subq.w #1,DELAY(a5)
    bne do_return

grav_top:
    moveq #0,d4
    lea ROW+674(a5),a0
    moveq #9,d3

grav_col:
    move.l a0,a1
    moveq #21,d1

grav_top_local:
    tst.w (a1)
    bne grav_block
    adda.w #-32,a1
    subq.w #1,d1
    bne grav_top_local
    bra grav_continue

grav_block:
    subq.w #1,d1
    beq grav_continue
    adda.w #-32,a1
    tst.w (a1)
    bne grav_block
    moveq #1,d4
    moveq #22,d0
    sub.w d1,d0

grav_falling:
    move.w 32(a1),(a1)
    adda.w #32,a1
    subq.w #1,d0
    bne grav_falling
    clr.w (a1)

grav_continue:
    addq.w #2,a0
    dbra d3,grav_col
    move.w #18,DELAY(a5)
    tst.w d4
    bne do_return
    move.w #1,DEFER(a5)
    move.w #22,DELAY(a5)
    addi.w #74,d6
    move.w d6,DURATION(a5)
    rts

grav_test:
    cmpi.w #22,DELAY(a5)
    bne grav_waiting
    bsr render_fall

grav_waiting:
    subq.w #1,DELAY(a5)
    bne do_return
    lea ROW+34(a5),a0
    moveq #0,d4

grav_full:
    moveq #9,d1

grav_check:
    tst.w (a0)+
    beq grav_end
    dbra d1,grav_check
    addq.w #1,d4
    adda.w #12,a0
    cmpi.w #20,d4
    bcs grav_full

grav_end:
    tst.w d4
    beq do_return
    moveq #8,d6
    sub.w PENDING(a4),d6
    cmp.w d4,d6
    bls.s grav_number
    move.w d4,d6

grav_number:
    jsr SO_COMPACTION
    move.l RNGFX,d0
    bsr generate
    move.l d0,RNGFX
    swap d0
    andi.l #32767,d0
    divu #10,d0
    swap d0
    move.w d0,d3
    add.w d3,d3
    move.w d4,d2
    move.w d4,d0
    lsl.w #5,d0
    lea ROW+2(a5),a0
    adda.w d0,a0

grav_send:
    move.w PENDING(a4),d0
    cmpi.w #8,d0
    bcc grav_after
    mulu #20,d0
    lea GARBAGE+2(a4),a1
    adda.w d0,a1
    move.l a1,a2
    moveq #9,d1

grav_copy:
    move.w (a0)+,d0
    cmpi.w #7,PENDING(a4)
    bne grav_write
    tst.w d1
    beq grav_hole

grav_write:
    move.w d0,(a1)+
    dbra d1,grav_copy

grav_hole:
    adda.w d3,a2
    move.l a2,d0
    sub.l a4,d0
    cmpi.w #QUEUE,d0
    bcc grav_charge
    clr.w (a2)

grav_charge:
    cmpi.w #1,d6
    beq grav_after
    addq.w #1,PENDING(a4)
    adda.w #-52,a0
    subq.w #1,d2
    bne grav_send

grav_after:
    cmpi.w #20,d4
    bcs cutoff_bottom
    lea ROW+34(a5),a0
    moveq #19,d0

grav_all:
    moveq #4,d1

grav_part:
    clr.l (a0)+
    dbra d1,grav_part
    adda.w #12,a0
    dbra d0,grav_all
    rts
