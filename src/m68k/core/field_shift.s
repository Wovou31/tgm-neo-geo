; Drive the DEL FIELD and MOVE FIELD transitions.

filter_fields:
    move.w ACTIVE(a5),d0
    cmpi.w #1,d0
    beq silver_opponent
    cmpi.w #11,d0
    beq silver_opponent
    cmpi.w #13,d0
    beq silver_opponent
    cmpi.w #14,d0
    beq silver_opponent
    subi.w #4,d0
    cmpi.w #4,d0
    bhi field_opponent
    move.w #4,VIEW(a5)
    cmpi.w #4,d0
    beq do_return
    cmpi.w #2,d0
    bcs do_return
    move.w ANIM(a5),d0
    subq.w #2,d0
    cmpi.w #47,d0
    bhi do_return
    cmpi.w #15,ACTIVE(a6)
    beq do_return
    cmpi.w #15,1024+ACTIVE(a6)
    beq do_return
    cmpi.w #$7046,d7
    beq field_left
    cmpi.w #6,VIEW(a6)
    beq do_return
    addi.w #48,d0

field_left:
    cmpi.w #7,ACTIVE(a5)
    bne field_index
    addi.w #96,d0

field_index:
    lsl.w #2,d0
    move.w d0,FLASH(a5)
    move.w #6,VIEW(a5)
    rts

field_opponent:
    tst.w ACTIVE(a5)
    bne filter_fall
    tst.w END_NEGA(a5)
    bne do_return
    move.l a6,a0
    cmpi.w #$7046,d7
    bne help_opponent
    lea 1024(a6),a0

help_opponent:
    move.w ACTIVE(a0),d0
    bne type_help
    move.w RESERVED(a5),d0
    or.w SPECIAL(a5),d0
    cmpi.w #$220,d0
    beq silver_opponent
    cmpi.w #$250,d0
    beq silver_opponent
    move.w RESERVED(a0),d0
    or.w SPECIAL(a0),d0
    cmpi.w #$220,d0
    beq silver_opponent
    cmpi.w #$250,d0
    beq silver_opponent
    tst.w END_NEGA(a0)
    beq do_return
    cmpi.w #14,FXDATA(a5)
    beq silver_opponent
    cmpi.w #7,FXDATA(a0)
    bne do_return
    bra silver_opponent

type_help:
    cmpi.w #15,d0
    beq filter_fall
    subi.w #4,d0
    cmpi.w #4,d0
    bhi do_return

silver_opponent:
    move.w #5,VIEW(a5)
    rts

edge_silver:
    cmpi.w #5,(a4)
    bne tint_silver
    cmpi.w #8,10(a4)
    beq do_return

tint_silver:
    clr.w (a4)
    bsr tones_relief
    move.w #8,10(a4)
    moveq #1,d1
    move.w RESERVED(a5),d2
    or.w SPECIAL(a5),d2
    cmpi.w #$220,d2
    beq silver_charge
    cmpi.w #$250,d2
    bne silver_standard

silver_charge:
    move.w #6,$2ffff0
    lea SILVER_CHARGE1,a2
    lea $400000+189*32,a3
    tst.w d7
    beq nega_index
    lea SILVER_CHARGE2,a2
    lea $400000+215*32,a3
    bra nega_index

silver_standard:
    move.w #5,$2ffff0
    lea FADE_SILVER1,a2
    lea $400000+189*32,a3
    tst.w d7
    beq nega_index
    lea FADE_SILVER2,a2
    lea $400000+215*32,a3
    bra nega_index

pose_field:
    move.w #5,$2ffff0
    move.w FLASH(a5),d0
    lea POSES_FIELDS,a0
    move.l (a0,d0.w),a0
    rts

compose_field:
    bsr pose_field
    bra cells_fall

grid_field:
    move.w #1,INC
    lea DATA,a1
    move.w #(PROJ1+92)*64,d5
    cmpi.w #$7046,d7
    beq selection_grid
    move.w #(PROJ2+92)*64,d5
    bra selection_grid

movement_fields:
    cmpi.w #6,VIEW(a6)
    bne field_second
    move.l a6,a5
    move.w #8,OPTICAL1
    move.w #PROJ1+40,d5
    move.w #BLOCKS1,d6
    bra place_field

field_second:
    cmpi.w #6,1024+VIEW(a6)
    bne do_return
    lea 1024(a6),a5
    move.w #8,OPTICAL2
    move.w #PROJ2+40,d5
    move.w #BLOCKS2,d6

place_field:
    move.w NX(a5),d0
    subq.w #2,d0
    mulu #1088,d0
    lea SHADES+1056,a0
    adda.w d0,a0
    cmpi.w #BLOCKS1,d6
    bne palette_field_right
    lea $400000+190*32+2,a1
    move.w #$222,20(a1)
    lea REF_NEXT1,a2
    bra palette_field

palette_field_right:
    lea $400000+216*32+2,a1
    move.w #$111,20(a1)
    lea REF_NEXT2,a2

palette_field:
    moveq #8,d1

shade_field:
    move.w (a0)+,d0
    move.w d0,(a1)+
    move.w d0,(a2)+
    dbra d1,shade_field
    move.w (a0),(a1)
    bsr pose_field
    move.l a0,a2
    move.w ANIM(a5),d0
    cmpi.w #28,d0
    beq field_already_pose
    subi.w #15,d0
    cmpi.w #9,d0
    bhi field_new

field_already_pose:
    move.w 18(a2),d1
    beq field_output
    move.w GDISPLAY(a5),d0
    subi.w #26,d0
    cmpi.w #25,d0
    bhi field_output
    add.w d0,d0
    adda.w #20,a2
    subq.w #1,d1

field_reflection:
    move.l (a2)+,a1
    move.l (a2)+,a0
    move.w (a0,d0.w),(a1)
    dbra d1,field_reflection

field_output:
    move.w #0,$2ffff0
    rts

field_new:
    move.l 4(a2),a0
    move.l 8(a2),a3
    move.w NX(a5),d0
    subq.w #2,d0
    mulu #24,d0
    adda.w d0,a3
    lea DATA,a1
    move.w #1,INC
    move.w d6,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    move.w #(496-6)*128+2,d2
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    moveq #21,d1
    moveq #0,d2

field_hide:
    move.w d2,(a1)
    dbra d1,field_hide
    lsl.w #6,d6
    moveq #2,d1

field_piece:
    move.w d6,ADDR
    move.w (a3)+,(a1)
    move.w (a3)+,(a1)
    move.w (a3)+,(a1)
    move.w (a3)+,(a1)
    addi.w #64,d6
    dbra d1,field_piece
    move.w d5,d0
    addi.w #$8400,d0
    bsr field_positions
    subi.w #$200,d0
    bsr field_positions
    lsl.w #6,d5
    move.w (a0)+,d4

field_sprite:
    move.w d5,ADDR
    move.w (a0)+,d1

field_word:
    move.w (a0)+,(a1)
    dbra d1,field_word
    addi.w #64,d5
    dbra d4,field_sprite
    move.l 12(a2),a0
    move.w 16(a2),d3
    bsr palette_moving_fall
    move.w #5,$2ffff0
    bra field_already_pose

field_positions:
    move.w d0,ADDR
    moveq #71,d1

field_pos:
    move.w (a0)+,(a1)
    dbra d1,field_pos
    rts

edge_field:
    cmpi.w #8,(a4)
    bne check_blue
    bsr pause_frame
    bsr paint_blue
    bra render_fall

check_blue:
    cmpi.w #5,(a4)
    bne paint_blue
    cmpi.w #7,10(a4)
    beq zone_del

paint_blue:
    clr.w (a4)
    bsr tones_relief
    moveq #7,d1
    move.w d1,10(a4)
    bra blue_phase

fade_blue:
    move.w END_NEGA(a5),d1

blue_phase:
    move.w #5,$2ffff0
    lea FADE_BLUE1,a2
    lea $400000+189*32,a3
    tst.w d7
    beq nega_index
    lea FADE_BLUE2,a2
    lea $400000+215*32,a3
    bra nega_index

zone_del:
    cmpi.w #5,ACTIVE(a5)
    bhi do_return
    move.w ANIM(a5),d0
    subq.w #2,d0
    cmpi.w #80,d0
    bhi do_return
    addi.w #80,d5
    cmpi.w #80,d0
    beq end_del
    lea $400000+190*32+30,a1
    lea OUTLINES_DEL1,a0
    tst.w d7
    beq tint_del
    lea $400000+216*32+30,a1
    lea OUTLINES_DEL2,a0

tint_del:
    move.w ORIGIN_TESTCARD,d1
    add.w ELAPSED+2,d1
    move.w #$7fff,d2
    btst #0,d1
    beq white_del
    move.w #$100f,d2

white_del:
    move.w d2,(a1)
    move.l PAL_OBJ2,-12(a1)
    move.w PAL_OBJ2+4,-8(a1)
    tst.w d0
    bne do_return
    move.w #5,$2ffff0
    lea GRAY_DEL,a2
    move.l (a2)+,-28(a1)
    move.l (a2)+,-24(a1)
    move.l (a2)+,-20(a1)
    move.l (a2)+,-16(a1)
    move.w #$8888,-6(a1)
    move.w FXHEIGHT(a5),d0
    subq.w #1,d0
    cmpi.w #5,ACTIVE(a5)
    bne del_index
    addi.w #20,d0

del_index:
    mulu #168,d0
    adda.w d0,a0
    move.w d5,d0
    addi.w #$8400,d0
    lea DATA,a1
    bsr del_six
    subi.w #$200,d0
    bsr del_six
    lsl.w #6,d5
    moveq #5,d2

del_col:
    move.w d5,ADDR
    moveq #11,d1

del_word:
    move.w (a0)+,(a1)
    dbra d1,del_word
    addi.w #64,d5
    dbra d2,del_col
    move.w #0,$2ffff0
    rts

del_six:
    move.w d0,ADDR
    moveq #5,d1

del_position:
    move.w (a0)+,(a1)
    dbra d1,del_position
    rts

end_del:
    addi.w #$8200,d5
    move.w d5,ADDR
    moveq #5,d0

del_mask:
    move.w #0,DATA
    dbra d0,del_mask
    rts

end_on_fade:
    lea $101000,a6
    btst #0,FRAME+3
    beq output_buffer
    lea $101800,a6

output_buffer:
    bsr display
    bsr frames_versus
    bsr verdict_fields
    cmpi.w #107,RESTART
    bcs verdict_frozen
    bsr stopwatch
    bsr time

verdict_frozen:
    lea J1,a5
    bsr gray_fade
    lea J2,a5
    bsr gray_fade
    bsr archive
    cmpi.w #104,RESTART
    bhi again
    move.b #3,FINISH
    bra again

gray_fade:
    tst.w END_NEGA(a5)
    beq gray
    subq.w #1,END_NEGA(a5)
    bra gray

grid_defeat:
    lea ROW+642(a5),a0
    moveq #9,d6

loss_col:
    moveq #1,d2

loss_parity:
    moveq #9,d4

loss_block:
    move.l (a2)+,a3
    move.w (a0),d0
    beq loss_empty
    andi.w #15,d0
    lsl.w #2,d0
    move.l (a3,d0.w),(a4)+
    bra loss_next

loss_empty:
    tst.w 32(a0)
    beq without_line
    cmpi.w #110,PH(a5)
    beq without_line
    move.w a0,d3
    andi.w #1023,d3
    cmpi.w #ROW+576,d3
    bcs without_line
    move.w a4,d3
    lea 800(a1),a3
    move.l (a3,d3.w),a3
    move.w 4(a3),(a4)+
    move.w 128(a3),(a4)+
    bra loss_next

without_line:
    move.w a4,d3
    move.l (a1,d3.w),(a4)+

loss_next:
    adda.w #-64,a0
    dbra d4,loss_block
    adda.w #608,a0
    dbra d2,loss_parity
    adda.w #66,a0
    dbra d6,loss_col
    move.w #0,$2ffff0
    rts

verdict_fields:
    cmpi.w #107,RESTART
    bhi do_return
    move.w #1,INC
    move.w #$8200+BLOCKS1+20,d0
    cmpi.w #110,PH(a6)
    bcc mask_loser
    move.w #$8200+BLOCKS2+20,d0

mask_loser:
    move.w d0,ADDR
    move.w #0,DATA
    move.w #0,DATA
    move.w #0,DATA
    cmpi.w #107,RESTART
    beq do_return
    move.w #5,$2ffff0
    lea ISSUE_0,a0
    move.w RESTART,d0
    btst #1,d0
    bne issue_ochre
    lea ISSUE_1,a0

issue_ochre:
    lea $400000+157*32,a1
    bsr copy_32
    lea DATA,a1
    lea VERDICTS,a0
    move.w #PROJ1+100,d5
    cmpi.w #110,PH(a6)
    bcc issue_left
    adda.w #12,a0

issue_left:
    bsr issue_word
    lea VERDICTS+24,a0
    move.w #PROJ2+100,d5
    cmpi.w #110,1024+PH(a6)
    bcc issue_right
    adda.w #12,a0

issue_right:
    bsr issue_word
    move.w #0,$2ffff0
    move.w #32,INC
    rts

issue_word:
    move.w d5,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    move.w #(496-107)*128+1,d1
    move.w d1,(a1)
    move.w d1,(a1)
    move.w d1,(a1)
    lsl.w #6,d5
    moveq #2,d1

issue_letter:
    move.w d5,ADDR
    move.w (a0)+,(a1)
    move.w #157*256+96,(a1)
    addi.w #64,d5
    dbra d1,issue_letter
    rts
