; Freeze both players while exchanging their stacks.

age_exchange:
    moveq #-1,d6
    cmpi.w #17,ACTIVE(a6)
    bne transfer_right
    move.w ANIM(a6),d6
    rts

transfer_right:
    cmpi.w #17,1024+ACTIVE(a6)
    bne do_return
    move.w 1024+ANIM(a6),d6
    rts

phase_exchange:
    subi.w #51,d6
    cmpi.w #19,d6
    bhi do_return
    move.w #4,$2ffff0
    lsl.w #2,d6
    lea STAGES_EXCHANGE,a0
    move.l (a0,d6.w),a0
    moveq #0,d6
    rts

prepare_exchange:
    bsr age_exchange
    bsr phase_exchange
    tst.w d6
    bne do_return
    move.l (a0),a1
    lea $6000(a6),a4
    lea $6542(a6),a5
    moveq #0,d7

segment_exchange:
    move.w (a1)+,d1
    bne prepare_segment
    bsr age_exchange
    jsr reserve_icons
    bra bank_exchange

prepare_segment:
    lea (a6,d1.w),a0
    move.w (a1)+,d1
    move.w (a1)+,d2
    move.l (a1)+,a2
    move.w (a0),d0
    beq hole_exchange
    andi.w #15,d0
    move.w (a0),d3
    andi.w #$430,d3
    cmpi.w #$20,d3
    bne color_exchange
    moveq #9,d0

color_exchange:
    cmpi.w #9,d0
    bls outline_exchange
    moveq #1,d0

outline_exchange:
    addi.w #15,d0
    lsl.w #2,d0
    tst.b -2(a0)
    bne peak_exchange
    addq.w #1,d0

peak_exchange:
    tst.b 32(a0)
    bne index_exchange
    addq.w #2,d0
    bra index_exchange

hole_exchange:
    lea (a0,d1.w),a3
    tst.w 32(a3)
    beq coin_bottom_exchange
    addq.w #1,d0

coin_bottom_exchange:
    tst.w -32(a3)
    beq bottom_exchange
    addq.w #2,d0

bottom_exchange:
    tst.w -32(a0)
    beq top_exchange
    addq.w #4,d0

top_exchange:
    tst.w 32(a0)
    beq left_exchange
    addq.w #8,d0

left_exchange:
    tst.w -2(a0)
    beq right_exchange
    addi.w #16,d0

right_exchange:
    tst.w 2(a0)
    beq index_exchange
    addi.w #32,d0

index_exchange:
    btst #2,(a0)
    beq segment_ordinary
    jsr record_icon

segment_ordinary:
    addq.w #4,a1
    lsl.w #2,d0
    move.l (a2,d0.w),a2

lines_exchange:
    move.l (a2)+,(a4)+
    dbra d2,lines_exchange
    bra segment_exchange

ribbons_exchange:
    cmpi.b #2,PLAYERS
    bne do_return
    bsr age_exchange
    cmpi.w #25,d6
    beq crossbars_exchange_vram
    cmpi.w #50,d6
    beq open_exchange_vram
    cmpi.w #71,d6
    beq close_exchange_vram
    bsr phase_exchange
    tst.w d6
    bne do_return
    move.w #1,INC
    lea DATA,a1
    lea ADDR,a2
    addq.w #4,a0
    move.w #(PROJ1+52)*64,(a2)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w #(PROJ1+53)*64,(a2)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w #(PROJ2+52)*64,(a2)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w #(PROJ2+53)*64,(a2)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w #$8400+PROJ1+52,(a2)
    bsr positions_exchange
    move.w #$8400+PROJ2+52,(a2)
    bsr positions_exchange
    bsr inks_exchange
    move.l ELAPSED,d0
    jsr tones_icons
    lea ADDRESSES_EXCHANGE,a0
    lea $6000(a6),a4
    moveq #79,d0

lines_exchange_local:
    move.w (a0)+,(a2)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a0)+,(a2)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a0)+,(a2)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a0)+,(a2)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    dbra d0,lines_exchange_local

bank_exchange:
    move.w #0,$2ffff0
    rts

positions_exchange:
    moveq #11,d0

position_line:
    move.w (a0)+,(a1)
    dbra d0,position_line
    rts

inks_exchange:
    lea $400000+157*32,a3
    move.w #183,d2
    bsr copy_exchange
    lea $400000+193*32,a3
    moveq #103,d2
    bsr copy_exchange
    lea $400000+184*32,a3
    moveq #7,d2
    bsr copy_exchange
    lea $400000+190*32,a3
    moveq #7,d2
    bsr copy_exchange
    lea $400000+216*32,a3
    moveq #7,d2
    bsr copy_exchange
    lea $400000+125*32,a3
    moveq #15,d2
    bsr copy_exchange
    lea $400000+129*32,a3
    moveq #15,d2
    bsr copy_exchange
    moveq #2,d3
    cmpi.w #17,ACTIVE(a6)
    beq sender_left
    moveq #0,d3
    adda.w #1056,a0

sender_left:
    lea $400000+218*32,a3
    move.w #263,d2
    bsr copy_exchange
    lea $6500(a6),a0
    adda.w d3,a0
    lea $400000+189*32+2,a3
    bsr seam_exchange
    lea $6520(a6),a0
    cmpi.w #17,ACTIVE(a6)
    beq seam_right
    addq.w #2,a0

seam_right:
    lea $400000+215*32+2,a3

seam_exchange:
    moveq #7,d2

ink_seam:
    move.w (a0)+,(a3)+
    addq.w #2,a0
    dbra d2,ink_seam
    rts

copy_exchange:
    move.l (a0)+,(a3)+
    dbra d2,copy_exchange
    rts

close_exchange_vram:
    lea MOVING_PAL,a0
    lea $400000+157*32,a3
    move.w #183,d2
    bsr copy_exchange
    lea MOVING_PAL+(193-157)*32,a0
    lea $400000+193*32,a3
    moveq #103,d2
    bsr copy_exchange
    lea MOVING_PAL+(218-157)*32,a0
    lea $400000+218*32,a3
    move.w #263,d2
    bsr copy_exchange
    lea MOVING_PAL+(184-157)*32,a0
    lea $400000+184*32,a3
    moveq #7,d2
    bsr copy_exchange
    lea MOVING_PAL+(189-157)*32,a0
    lea $400000+189*32,a3
    moveq #15,d2
    bsr copy_exchange
    lea MOVING_PAL+(215-157)*32,a0
    lea $400000+215*32,a3
    moveq #15,d2
    bsr copy_exchange
    lea PAL2+(125-16)*32,a0
    lea $400000+125*32,a3
    moveq #15,d2
    bsr copy_exchange
    lea PAL2+(129-16)*32,a0
    lea $400000+129*32,a3
    moveq #15,d2
    bsr copy_exchange
    lea CLOSE_EXCHANGE,a0
    bra set_exchange

crossbars_exchange_vram:
    lea CROSSBARS_EXCHANGE,a0
    bra set_exchange

open_exchange_vram:
    lea OPEN_EXCHANGE,a0

set_exchange:
    move.w #1,INC
    move.w #4,$2ffff0
    lea DATA,a1

list_exchange:
    move.w (a0)+,d0
    bmi bank_exchange
    move.w (a0)+,ADDR

command_exchange:
    move.w (a0)+,(a1)
    dbra d0,command_exchange
    bra list_exchange

exchange_columns:
    bsr age_exchange
    cmpi.w #51,d6
    bne column_modified
    move.w #0,$2ffff0
    bra reflection_opponent

column_modified:
    subi.w #52,d6
    cmpi.w #21,d6
    bhi begin_blocks
    lsr.w #1,d6
    beq column_exchange
    subq.w #1,d6
    cmpi.w #7,d6
    bls column_exchange
    moveq #7,d6

column_exchange:
    lea ROW+642(a5),a0
    add.w d6,d6
    adda.w d6,a0
    mulu #40,d6
    adda.w d6,a2
    adda.w d6,a4
    moveq #2,d6
    bra block_col
