; Animate the falling stack and compact each column.

filter_fall:
    cmpi.w #15,ACTIVE(a6)
    beq presence_fall
    cmpi.w #15,1024+ACTIVE(a6)
    bne do_return

presence_fall:
    cmpi.b #2,PLAYERS
    bne do_return
    move.w #15,VIEW(a5)
    clr.w FLASH(a5)
    cmpi.w #15,ACTIVE(a5)
    bne do_return
    tst.w DEFER(a5)
    bne do_return
    moveq #0,d0
    move.w ANIM(a5),d0
    subi.w #32,d0
    bcs do_return
    divu #18,d0
    swap d0
    cmpi.w #4,d0
    bhi do_return
    bne amplitude_fall
    moveq #1,d0

amplitude_fall:
    addq.w #1,d0
    cmpi.w #$7046,d7
    beq index_fall
    addq.w #4,d0

index_fall:
    lsl.w #2,d0
    move.w d0,FLASH(a5)
    rts

pose_fall:
    move.w #5,$2ffff0
    lea POSES_FALL-4,a0
    move.w FLASH(a5),d0
    move.l (a0,d0.w),a0
    rts

movement_fall:
    cmpi.w #6,OPTICAL1
    bne control_fall2
    move.w #$8200+PROJ1+40,d0
    move.w #4,OPTICAL1
    bra clear_fall

control_fall2:
    cmpi.w #6,OPTICAL2
    bne check_fall
    move.w #$8200+PROJ2+40,d0
    move.w #4,OPTICAL2

clear_fall:
    move.w #1,INC
    move.w d0,ADDR
    moveq #71,d1
    moveq #0,d0

clear_fall_col:
    move.w d0,DATA
    dbra d1,clear_fall_col

check_fall:
    cmpi.w #15,VIEW(a6)
    bne control_pose2
    tst.w FLASH(a6)
    beq control_pose2
    move.l a6,a5
    move.w #6,OPTICAL1
    move.w #PROJ1+40,d5
    move.w #$8200+BLOCKS1,d6
    bra paint_fall

control_pose2:
    cmpi.w #15,1024+VIEW(a6)
    bne do_return
    tst.w 1024+FLASH(a6)
    beq do_return
    lea 1024(a6),a5
    move.w #6,OPTICAL2
    move.w #PROJ2+40,d5
    move.w #$8200+BLOCKS2,d6

paint_fall:
    bsr pose_fall
    move.w NX(a5),d0
    subq.w #1,d0
    lsl.w #2,d0
    move.l (a0,d0.w),a2
    move.l (a2)+,a0
    move.w #1,INC
    lea DATA,a1
    move.w d5,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a0)+,d4
    move.w d4,d1

fall_x:
    move.w (a0)+,(a1)
    dbra d1,fall_x
    subi.w #$200,d0
    move.w d0,ADDR
    moveq #71,d1

fall_y:
    move.w (a0)+,(a1)
    dbra d1,fall_y
    move.w d6,ADDR
    moveq #24,d1

move_columns:
    move.w (a0)+,(a1)
    dbra d1,move_columns
    addi.w #$200,d6
    move.w d6,ADDR
    moveq #24,d1

move_xcoords:
    move.w (a0)+,(a1)
    dbra d1,move_xcoords
    lsl.w #6,d6
    moveq #4,d1

under_fall:
    move.w d6,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addi.w #64,d6
    dbra d1,under_fall
    lsl.w #6,d5

fall_sprite:
    move.w d5,ADDR
    move.w (a0)+,d1

fall_word:
    move.w (a0)+,(a1)
    dbra d1,fall_word
    addi.w #64,d5
    dbra d4,fall_sprite
    move.l (a2)+,a0
    tst.b TWENTY
    beq tint_fall_local
    move.l (a2),a0

tint_fall_local:
    move.w 4(a2),d3

palette_moving_fall:
    lea $400000+157*32,a1
    moveq #23,d2
    bsr range_fall
    lea $400000+193*32,a1
    moveq #13,d2
    bsr range_fall
    lea $400000+218*32,a1
    moveq #25,d2
    bsr range_fall
    move.w #0,$2ffff0
    rts

range_fall:
    tst.w d3
    beq do_return
    cmp.w d2,d3
    bcc range_full
    move.w d3,d2

range_full:
    sub.w d2,d3
    subq.w #1,d2

palette_fall:
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    dbra d2,palette_fall
    rts

grid_fall:
    move.w #1,INC
    lea DATA,a1
    move.w #BLOCKS1*64+320,d5
    cmpi.w #$7046,d7
    beq selection_grid
    move.w #BLOCKS2*64+320,d5
    bra selection_grid

compose_fall:
    tst.w FLASH(a5)
    beq prepare_nega
    bsr pose_fall

cells_fall:
    move.l (a0),a1
    moveq #30,d5
    cmpi.w #$7046,d7
    beq left_fall
    moveq #34,d5

left_fall:
    lea ROW+642(a5),a0
    moveq #9,d6

column_fall:
    moveq #1,d2

parity_fall:
    moveq #9,d4

cell_fall:
    move.w (a0),d0
    beq hole_fall
    move.l 4(a1),a3
    btst #10,d0
    bne item_fall
    btst #9,d0
    beq tint_simple
    move.w d0,d3
    andi.w #$2f0,d3
    cmpi.w #$220,d3
    bne tint_fall
    moveq #9,d0
    bra face_fall

tint_fall:
    cmpi.w #$210,d3
    bne tint_simple
    moveq #1,d0

tint_simple:
    andi.w #15,d0

face_fall:
    lsl.w #2,d0
    tst.b -2(a0)
    bne peak_fall
    addi.w #192,d0

peak_fall:
    tst.b 32(a0)
    bne top_fall
    addi.w #384,d0

top_fall:
    move.l (a3,d0.w),(a4)+
    bra continue_fall

item_fall:
    move.w d0,d3
    andi.w #15,d3
    add.w d3,d3
    lea inks_fall,a2
    move.w (a2,d3.w),d3
    andi.w #$1f0,d0
    lsr.w #2,d0
    addi.w #60,d0
    bsr outline_fall
    move.l (a3,d0.w),d0
    or.w d3,d0
    move.l d0,(a4)+
    bra continue_fall

inks_fall:
    dc.w 0,0,48*256,133*256,136*256,137*256,140*256,45*256,124*256

outline_fall:
    tst.b -2(a0)
    bne above_fall
    addi.w #192,d0

above_fall:
    tst.b 32(a0)
    bne do_return
    addi.w #384,d0
    rts

hole_fall:
    move.l (a1),a3
    move.l a0,a2
    adda.w d5,a2
    moveq #0,d3
    move.w -2(a0),d3
    or.w 2(a0),d3
    or.l (a2),d3
    or.l -64(a2),d3
    bne neighbor_fall
    cmpi.w #34,d5
    bcs hollow_fall
    move.w -2(a2),d3
    or.w -66(a2),d3
    beq hollow_fall

neighbor_fall:
    tst.w (a2)
    beq coin_bottom_fall
    addq.w #2,d0

coin_bottom_fall:
    tst.w -64(a2)
    beq face_bottom_fall
    addq.w #4,d0

face_bottom_fall:
    tst.w -32(a0)
    beq face_top_fall
    addq.w #8,d0

face_top_fall:
    tst.w 32(a0)
    beq face_left_fall
    ori.w #16,d0

face_left_fall:
    tst.w -2(a0)
    beq face_right_fall
    ori.w #32,d0

face_right_fall:
    tst.w 2(a0)
    beq hollow_fall
    ori.w #64,d0

hollow_fall:
    move.w (a3,d0.w),(a4)+
    move.w 128(a3),(a4)+

continue_fall:
    addq.l #8,a1
    adda.w #-64,a0
    dbra d4,cell_fall
    adda.w #608,a0
    dbra d2,parity_fall
    adda.w #66,a0
    dbra d6,column_fall
    move.w #0,$2ffff0
    rts

render_fall:
    lea MOVING_PAL,a0
    lea $400000+157*32,a1
    moveq #61,d3
    moveq #23,d2
    bsr range_fall
    lea MOVING_PAL+(193-157)*32,a0
    lea $400000+193*32,a1
    moveq #13,d2
    bsr range_fall
    lea MOVING_PAL+(218-157)*32,a0
    lea $400000+218*32,a1
    moveq #25,d2
    bra range_fall
