; Rebuild faces and outlines for NEGA FIELD.

prepare_nega:
    btst #0,FINISH
    bne begin_blocks
    move.w #3,$2ffff0
    lea HOLLOW_NEGA1-800,a1
    moveq #30,d5
    cmpi.w #$7046,d7
    beq nega_base
    lea HOLLOW_NEGA2-800,a1
    moveq #32,d5

nega_base:
    move.w a4,d3
    neg.w d3
    adda.w d3,a1
    cmpi.w #110,PH(a5)
    bcc grid_defeat
    cmpi.w #17,VIEW(a5)
    beq exchange_columns
    cmpi.w #17,ACTIVE(a5)
    beq exchange_columns
    bra begin_blocks

hollow_nega:
    move.l a0,a3
    adda.w d5,a3
    moveq #0,d3
    move.w -2(a0),d3
    or.w 2(a0),d3
    or.l -64(a3),d3
    or.l (a3),d3
    bne relief_used
    move.w a4,d3
    move.l (a1,d3.w),(a4)+
    rts

relief_used:
    adda.w #-32,a3
    cmpi.w #32,d5
    bcs nega_left_high
    addq.l #2,a3

nega_left_high:
    tst.w 32(a3)
    beq nega_coin_bottom
    move.w a0,d3
    andi.w #1023,d3
    cmpi.w #ROW+192,d3
    bcs nega_coin_bottom
    addq.w #2,d0

nega_coin_bottom:
    tst.w -32(a3)
    beq nega_below
    move.w a0,d3
    andi.w #1023,d3
    cmpi.w #ROW+192,d3
    bcc nega_below
    addq.w #4,d0
    tst.b -32(a3)
    bne nega_below
    btst #4,-31(a3)
    beq nega_below
    ori.w #2,d0

nega_below:
    tst.w -32(a0)
    beq nega_above
    tst.b -32(a0)
    beq nega_moving_bottom
    cmpi.w #6,d0
    bne nega_face
    move.w #128,d0
    bra nega_above

nega_moving_bottom:
    btst #4,-31(a0)
    bne nega_shadow_moving
    cmpi.w #4,d0
    bne nega_face
    cmpi.w #30,d5
    bne nega_face
    cmpi.w #13,VIEW(a5)
    bne nega_face
    tst.b -34(a0)
    bne nega_face
    tst.b -2(a0)
    beq nega_face
    move.w #146,d0
    tst.b 32(a0)
    beq nega_address
    addq.w #2,d0
    bra nega_address

nega_shadow_moving:
    cmpi.w #4,d0
    bne nega_tint_bottom
    moveq #2,d0
    bra nega_above

nega_tint_bottom:
    ori.w #2,d0

nega_face:
    addq.w #8,d0

nega_above:
    tst.w 32(a0)
    beq nega_left
    tst.b 32(a0)
    bne nega_outline
    move.w a0,d3
    andi.w #1023,d3
    cmpi.w #ROW+512,d3
    bcs nega_left
    ori.w #4,d0
    bra nega_left

nega_outline:
    ori.w #16,d0

nega_left:
    tst.w -2(a0)
    beq nega_right
    tst.b -2(a0)
    beq nega_piece_left
    ori.w #32,d0

nega_right:
    cmpi.w #32,d5
    bcs nega_choice
    tst.w 2(a0)
    beq nega_choice
    tst.b 2(a0)
    bne nega_side
    btst #4,3(a0)
    beq nega_side
    move.w a0,d3
    andi.w #1023,d3
    cmpi.w #ROW+192,d3
    bcs nega_shadow_low
    cmpi.w #ROW+512,d3
    bcc nega_choice
    ori.w #68,d0
    bra nega_choice

nega_shadow_low:
    cmpi.w #128,d0
    bcs right_shadow_low
    subi.w #120,d0

right_shadow_low:
    addi.w #146,d0
    bra nega_address

nega_piece_left:
    cmpi.w #32,d5
    bcc nega_right
    btst #4,-1(a0)
    beq nega_side
    ori.w #32,d0

nega_side:
    ori.w #64,d0

nega_choice:
    cmpi.w #128,d0
    bcs nega_address
    lsr.w #3,d0
    addi.w #114,d0

nega_address:
    move.w a4,d3
    lea 800(a1),a3
    move.l (a3,d3.w),a3
    move.w (a3,d0.w),(a4)+
    move.w 128(a3),(a4)+
    rts

tones_nega:
    bsr tones_relief
    bra remove_shot

tones_relief:
    move.w #3,$2ffff0
    tst.w d7
    bne tones_nega_right
    lea TONES_NEGA1,a0
    bsr tones_hollow_left
    lea $400000+191*32,a1
    bsr copy_32
    bra tones_nega_end

tones_hollow_left:
    lea $400000+182*32,a1
    bsr copy_32
    lea $400000+185*32,a1
    moveq #31,d2
    bra word_optical

tones_nega_right:
    lea TONES_NEGA2,a0
    bsr tones_hollow_right
    lea $400000+217*32,a1
    moveq #7,d2
    bsr word_optical
    bra tones_nega_end

tones_hollow_right:
    lea $400000+208*32,a1
    moveq #55,d2
    bra word_optical

tones_nega_end:
    move.w #0,$2ffff0
    rts

fade_nega:
    cmpi.w #5,(a4)
    bne other_fade
    cmpi.w #7,10(a4)
    beq fade_blue

other_fade:
    cmpi.w #6,END_NEGA(a5)
    bne fade_bevel
    move.w (a4),10(a4)
    bsr tones_relief

fade_bevel:
    move.w #3,$2ffff0
    lea FADE_NEGA1,a2
    lea $400000+189*32,a3
    tst.w d7
    beq nega_phase
    lea FADE_NEGA2,a2
    lea $400000+215*32,a3

nega_phase:
    move.w END_NEGA(a5),d1

nega_index:
    subq.w #1,d1
    mulu #368,d1
    lea 240(a2),a0
    adda.w d1,a0
    lea $400000+180*32,a1
    tst.w d7
    beq nega_metal
    lea $400000+206*32,a1

nega_metal:
    move.l a0,-(a7)
    cmpi.w #3,10(a4)
    bne nega_red
    lea FADE_GREEN1,a0
    tst.w d7
    beq nega_green
    lea FADE_GREEN2,a0

nega_green:
    move.w END_NEGA(a5),d1
    subq.w #1,d1
    lsl.w #7,d1
    adda.w d1,a0

nega_red:
    bsr copy_32
    move.l a3,a1
    bsr copy_32
    move.l (a7)+,a0
    adda.w #128,a0
    lea DATA,a1
    addi.w #40,d5
    sub.w 8(a4),d5
    move.w d5,d3
    lsl.w #6,d3
    move.w #64,INC
    move.w d3,ADDR
    bsr nega_words32
    cmpi.w #5,(a4)
    beq nega_already_pose
    move.w #5,(a4)
    move.w #-1,4(a4)
    move.l a0,a3
    lea 160(a2),a0
    move.w d3,d0
    addq.w #1,d0
    move.w d0,ADDR
    bsr nega_words32
    move.w #1,INC
    move.l a2,a0
    addi.w #$8400,d5
    move.w d5,ADDR
    bsr nega_words40
    subi.w #$200,d5
    move.w d5,ADDR
    bsr nega_words40
    move.l a3,a0

nega_already_pose:
    move.w #1,INC
    adda.w #224,a2
    addi.w #32*64,d3
    moveq #7,d0

nega_rising:
    move.w (a2)+,d4
    bsr strip_eleven
    dbra d0,nega_rising
    move.w #0,$2ffff0
    cmpi.w #6,END_NEGA(a5)
    bne do_return
    cmpi.w #40,PH(a5)
    bne do_return
    tst.w NEXTMARK(a5)
    bne do_return
    cmpi.w #40,WAIT(a5)
    bcc do_return
    move.w #BLOCKS1*64,d5
    tst.w d7
    beq return_line
    move.w #BLOCKS2*64,d5

return_line:
    bsr selection_grid
    move.w #1,INC
    rts

nega_words40:
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)

nega_words32:
    moveq #3,d2

nega_eight:
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    dbra d2,nega_eight
    rts
