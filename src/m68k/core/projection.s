; Projection setup and transfers for SPIN and PRESS.

filter:
    btst #0,FINISH
    beq filter_active
    jmp verdict_filter

filter_active:
    tst.w VIEW(a5)
    bne view_present
    cmpi.b #2,PLAYERS
    beq filter_fields
    rts

view_present:
    cmpi.w #9,VIEW(a5)
    beq angle_half
    cmpi.w #10,VIEW(a5)
    beq recoil
    cmpi.w #16,VIEW(a5)
    beq radius_x
    cmpi.w #3,VIEW(a5)
    beq pose_spin
    cmpi.w #18,VIEW(a5)
    bne do_return
    tst.w FLASH(a5)
    beq pose_fixed
    rts

pose_spin:
    cmpi.w #24,FLASH(a5)
    bcs pose_fixed
    rts

pose_fixed:
    move.w #19,VIEW(a5)
    rts

compose_moving:
    tst.b FINISH
    beq moving_normal
    jmp verdict_stack

moving_normal:
    jsr LINES_PROJ
    lea ROW+642(a5),a0
    lea $2000(a5),a4
    moveq #14,d5
    move.w #125*256,d2
    move.w #129*256,d3
    cmpi.w #$7046,d7
    beq moving_launch
    move.w #139,d5
    move.w #126*256,d2
    move.w #130*256,d3

moving_launch:
    moveq #19,d6

moving_row:
    btst d6,d1
    beq moving_resume
    moveq #9,d4

moving_cell:
    moveq #0,d0
    move.b 1(a0),d0
    beq moving_hollow
    cmpi.w #9,d0
    bhi moving_active
    add.w d5,d0
    lsl.w #8,d0
    tst.b -2(a0)
    bne moving_top
    bset #16,d0

moving_top:
    tst.b 32(a0)
    bne moving_add
    bset #17,d0
    bra moving_add

moving_active:
    btst #4,d0
    bne moving_shadow
    move.w d2,d0
    bra moving_add

moving_shadow:
    move.w d3,d0
    bra moving_add

moving_hollow:
    tst.b -2(a0)
    beq moving_ceiling
    cmpi.b #$ff,-2(a0)
    beq moving_ceiling
    bset #16,d0

moving_ceiling:
    tst.b 32(a0)
    beq moving_floor
    bset #17,d0

moving_floor:
    tst.b -32(a0)
    beq moving_add
    cmpi.b #$ff,-32(a0)
    beq moving_add
    bset #18,d0

moving_add:
    move.l d0,(a4)
    adda.w #80,a4
    addq.w #2,a0
    dbra d4,moving_cell
    adda.w #-800,a4
    adda.w #-20,a0
    bra moving_descent

moving_resume:
    jsr COPY_PROJ

moving_descent:
    adda.w #-32,a0
    moveq #40,d0
    btst #0,d6
    bne moving_group
    moveq #-36,d0

moving_group:
    adda.w d0,a4
    dbra d6,moving_row

to_projection:
    move.w #PROJ1,d5
    cmpi.w #$7046,d7
    beq prepare_stack
    move.w #PROJ2,d5

prepare_stack:
    bsr pick_projection
    move.w 2(a2),d0
    mulu #6,d0
    adda.w #794,a2
    adda.w d0,a2
    lea $2000(a5),a0
    lea $6000(a5),a4
    move.w (a2)+,d6
    move.w d6,(a4)+
    beq prepare_end
    subq.w #1,d6
    move.l #14*256+80,d3

prepare_column:
    move.w (a2)+,d2
    move.w d2,(a4)+

proj_cells:
    move.w (a2)+,d1
    move.l (a0,d1.w),d0
    beq proj_missing
    tst.w d0
    beq proj_shadow
    ori.w #64,d0
    swap d0
    add.w (a2)+,d0
    cmpi.w #RELIEF_END,d0
    bcc.s proj_direct
    add.w d0,d0
    lea RELIEF_INDEX,a3
    move.w (a3,d0.w),d0

proj_direct:
    swap d0
    move.l d0,(a4)+
    addq.w #4,a2
    dbra d2,proj_cells
    bra proj_col_next

proj_missing:
    move.l d3,(a4)+
    addq.w #6,a2
    dbra d2,proj_cells
    bra proj_col_next

proj_shadow:
    addq.w #2,a2
    swap d0
    move.l (a2)+,a3
    add.w d0,d0
    move.w (a3,d0.w),(a4)+
    move.w d3,(a4)+
    dbra d2,proj_cells

proj_col_next:
    dbra d6,prepare_column

prepare_end:
    move.w #0,$2ffff0
    rts

pick_projection:
    cmpi.w #PROJ1,d5
    bne proj_right
    move.w #1,$2ffff0
    lea SPIN1,a0
    cmpi.w #3,VIEW(a5)
    beq proj_pose
    move.w #3,$2ffff0
    lea PRESS1,a0
    bra proj_pose

proj_right:
    move.w #2,$2ffff0
    lea SPIN2,a0
    cmpi.w #3,VIEW(a5)
    beq proj_pose
    move.w #3,$2ffff0
    lea PRESS2,a0

proj_pose:
    move.w FLASH(a5),d0
    lsl.w #2,d0
    move.l (a0,d0.w),a2
    rts

projection:
    lea $100150,a3
    move.w #PROJ1,d5
    cmpi.w #$7046,d7
    beq proj_mode
    addq.w #2,a3
    move.w #PROJ2,d5

proj_mode:
    cmpi.w #22,VIEW(a5)
    beq show_half
    tst.w HALF_ACTIVE-$100150(a3)
    bne sort_half
    cmpi.w #3,VIEW(a5)
    beq proj_start
    cmpi.w #18,VIEW(a5)
    beq proj_start
    tst.w (a3)
    beq do_return
    clr.w (a3)
    bsr switch_plan
    cmpi.w #PROJ1,d5
    bne end_projection2
    bsr output_projection1
    lea PAL2+(115-16)*32+22,a0
    lea PAL_NEXT1+20,a4
    bsr restore_next
    bra finish_projection

end_projection2:
    bsr output_projection2
    lea PAL2+(118-16)*32+22,a0
    lea PAL_NEXT2+20,a4
    bsr restore_next

finish_projection:
    move.w #1,INC
    move.w d5,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    moveq #0,d2
    moveq #10,d0

proj_off:
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    dbra d0,proj_off
    subi.w #$200-10,d1
    move.w d1,ADDR
    move.w #$fff,d2
    moveq #3,d0

proj_zoom_off:
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    move.w d2,(a1)
    dbra d0,proj_zoom_off
    move.w #32,INC
    rts

restore_next:
    move.l (a0)+,(a4)+
    move.l (a0)+,(a4)+
    move.w (a0),(a4)
    rts

proj_start:
    tst.w (a3)
    bne proj_scb
    move.w #-1,(a3)
    lea MOVING_PAL+(PALETTE_G-157)*32,a0
    lea $400000+PALETTE_G*32,a1
    cmpi.w #PROJ1,d5
    beq proj_render
    lea MOVING_PAL+(PALETTE_D-157)*32,a0
    lea $400000+PALETTE_D*32,a1

proj_render:
    bsr copy_32
    bsr copy_32
    lea DATA,a1
    jsr MG_REDUCED+12
    lea OPTICAL1,a0
    cmpi.w #PROJ1,d5
    beq proj_old_shot
    lea OPTICAL2,a0

proj_old_shot:
    tst.w 4(a0)
    beq proj_palette_plan
    move.w d5,d1
    addi.w #$8200+52,d1
    move.w d1,ADDR
    move.w #1,INC
    moveq #59,d0

clean_effects:
    move.w #0,(a1)
    dbra d0,clean_effects

proj_palette_plan:
    cmpi.w #PROJ1,d5
    bne setup_projection2
    bsr input_projection1
    bra proj_scb

setup_projection2:
    bsr input_projection2

proj_scb:
    move.w #1,INC
    bsr pick_projection
    move.l a2,a4
    addq.w #2,a2
    move.l a4,-(a7)
    move.w (a2)+,d6
    move.w d5,d4
    lsl.w #6,d4
    move.w d5,d1
    addi.w #$8000,d1
    move.w d1,ADDR
    move.w d6,d0

proj_zoom:
    move.w (a2)+,(a1)
    dbra d0,proj_zoom
    addi.w #$200,d1
    move.w d1,ADDR
    move.w d6,d0
    tst.w (a3)
    bpl proj_y
    moveq #9,d0

proj_y:
    cmpi.w #203,SESSION
    bcs.s proj_y_normal
    cmpi.w #3,VIEW(a5)
    bne.s proj_y_normal
    tst.b FINISH
    beq.s proj_y_normal
    jsr spin_shift
    bra.s proj_y_done

proj_y_normal:
    move.w (a2)+,(a1)
    dbra d0,proj_y_normal

proj_y_done:
    moveq #50,d0
    tst.l HALF_ACTIVE
    beq proj_limit
    moveq #46,d0

proj_limit:
    sub.w d6,d0
    tst.w (a3)
    bpl proj_remaining
    move.w d6,d2
    subi.w #9,d2
    add.w d2,d2
    adda.w d2,a2
    moveq #41,d0

proj_remaining:
    move.w #0,(a1)
    dbra d0,proj_remaining
    addi.w #$200,d1
    move.w d1,ADDR
    move.w d6,d0

proj_x:
    move.w (a2)+,(a1)
    dbra d0,proj_x
    moveq #6,d1

proj_frame:
    move.w d4,ADDR
    moveq #3,d0

proj_strip:
    move.w (a2)+,(a1)
    move.w (a2)+,(a1)
    move.w (a2)+,(a1)
    move.w (a2)+,(a1)
    move.w (a2)+,(a1)
    move.w (a2)+,(a1)
    move.w (a2)+,(a1)
    dbra d0,proj_strip
    addi.w #64,d4
    dbra d1,proj_frame
    move.w NX(a5),d0
    subq.w #2,d0
    mulu #56,d0
    move.l a2,a0
    adda.w d0,a0
    lea PAL_NEXT1-2,a4
    cmpi.w #PROJ1,d5
    beq proj_next
    lea PAL_NEXT2-2,a4

proj_next:
    moveq #7,d0

proj_palette:
    move.l (a0)+,(a4)+
    dbra d0,proj_palette
    moveq #2,d1

proj_preview:
    move.w d4,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addi.w #64,d4
    dbra d1,proj_preview
    move.l (a7)+,a4
    cmpi.w #PROJ1,d5
    bne proj_indicator2
    move.l a4,$106050
    bra proj_end

proj_indicator2:
    move.l a4,$106054
    bra proj_end

stacks_projected:
    move.w #1,INC
    lea DATA,a1
    tst.w $100150
    beq proj_stack2
    move.w #1,$2ffff0
    move.l a6,a5
    move.w #PROJ1,d5
    lea $100150,a3
    move.l $106050,a4
    bsr bank_pose
    lea $6000(a6),a2
    move.w #(PROJ1+10)*64,d4
    bsr proj_grid
    move.w #1,INC

proj_stack2:
    tst.w $100152
    beq proj_end
    move.w #2,$2ffff0
    lea 1024(a6),a5
    move.w #PROJ2,d5
    lea $100152,a3
    move.l $106054,a4
    bsr bank_pose
    lea $6400(a6),a2
    move.w #(PROJ2+10)*64,d4

proj_grid:
    move.w (a2)+,d6
    beq proj_end
    subq.w #1,d6

proj_column:
    move.w d4,ADDR
    move.w (a2)+,d2

transfer_moving:
    move.w (a2)+,(a1)
    move.w (a2)+,(a1)
    dbra d2,transfer_moving
    moveq #0,d0
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    addi.w #64,d4
    dbra d6,proj_column
    tst.w d7
    beq proj_end
    move.l $106058,a0
    addi.w #$8200+10,d5
    move.w d5,ADDR
    subq.w #1,d7

proj_enable:
    move.w (a0)+,(a1)
    dbra d7,proj_enable

proj_end:
    move.w #0,$2ffff0
    move.w #32,INC
    rts

bank_pose:
    cmpi.w #18,VIEW(a5)
    bne proj_tints
    move.w #3,$2ffff0

proj_tints:
    moveq #0,d7
    tst.w (a3)
    bpl proj_already_visible
    move.w 2(a4),d7
    subi.w #9,d7
    beq proj_already_visible
    move.w 2(a4),d0
    add.w d0,d0
    lea 26(a4),a0
    adda.w d0,a0
    move.l a0,$106058

proj_already_visible:
    move.w (a4),d0
    addq.w #1,d0
    cmp.w (a3),d0
    beq proj_light
    move.w d0,(a3)
    lea COLORS_PROJ,a0
    cmpi.w #1,d0
    beq proj_tint
    lea BACK_PROJ,a0

proj_tint:
    lea $400000+16*32,a4
    cmpi.w #PROJ1,d5
    beq proj_toggle
    lea $400000+141*32,a4

proj_toggle:
    moveq #55,d0

proj_tones:
    move.l (a0)+,(a4)+
    dbra d0,proj_tones

proj_light:
light_moving:
    cmpi.w #110,PH(a5)
    bls light_piece
    jmp verdict_gray

light_piece:
    move.w PI(a5),d0
    subq.w #2,d0
    bcs do_return
    cmpi.w #2,(a3)
    beq lighting_back
    mulu #1088,d0
    jsr op_grey_palette
    adda.w d0,a0
    lea PAL_ACTIVE1+4,a4
    lea PAL_SHADOW1+4,a3
    cmpi.w #PROJ1,d5
    beq moving_lighting
    lea PAL_ACTIVE2+4,a4
    lea PAL_SHADOW2+4,a3

moving_lighting:
    move.w LD(a5),d0
    cmpi.w #30,d0
    bls op_moving_ok
    moveq #30,d0

op_moving_ok:
    cmpi.w #30,PH(a5)
    bne moving_lock
    moveq #0,d0
    cmpi.w #1,WAIT(a5)
    bne moving_lock
    moveq #31,d0

moving_lock:
    lsl.w #5,d0
    move.l a0,d1
    adda.w d0,a0
    bra copy_shades

lighting_back:
    lea PAL_ACTIVE1+4,a4
    lea PAL_SHADOW1+4,a3
    cmpi.w #PROJ1,d5
    beq lighting_back_continue
    lea PAL_ACTIVE2+4,a4
    lea PAL_SHADOW2+4,a3

lighting_back_continue:
    lsl.w #5,d0
    lea BACK_PROJ+6,a0
    adda.w d0,a0
    move.l a0,d1
    subi.l #1024,d1

copy_shades:
    moveq #8,d0

moving_tints:
    move.w (a0)+,(a4)+
    dbra d0,moving_tints
    move.l d1,a0
    adda.w #1024,a0
    moveq #8,d0

moving_ghost:
    move.w (a0)+,(a3)+
    dbra d0,moving_ghost
    rts

switch_plan:
    move.w #1,INC
    move.w #64,d1
    lea MOVING1,a0
    cmpi.w #PROJ1,d5
    beq plan_left
    move.w #896,d1
    lea MOVING2,a0
    tst.w (a3)
    bne plan_copy
    lea PAL2+4480+728,a0
    bra plan_copy

plan_left:
    tst.w (a3)
    bne plan_copy
    lea PAL2+4480,a0

plan_copy:
    moveq #6,d3

plan_col:
    move.w d1,ADDR
    moveq #3,d0

plan_word:
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    dbra d0,plan_word
    addi.w #64,d1
    dbra d3,plan_col
    move.w #32,INC
    rts

input_projection1:
    lea COLORS_PROJ+224,a0
    lea 4195040,a4
    moveq #7,d0

input_tints1_0:
    move.l (a0)+,(a4)+
    dbra d0,input_tints1_0
    lea 4195232,a4
    moveq #15,d0

input_tints1_1:
    move.l (a0)+,(a4)+
    dbra d0,input_tints1_1
    rts

output_projection1:
    lea PAL2+0,a0
    lea 4194816,a4
    moveq #63,d0

output_tints1_0:
    move.l (a0)+,(a4)+
    dbra d0,output_tints1_0
    lea PAL2+416,a0
    lea 4195232,a4
    moveq #15,d0

output_tints1_8:
    move.l (a0)+,(a4)+
    dbra d0,output_tints1_8
    rts

input_projection2:
    lea COLORS_PROJ+224,a0
    lea 4199040,a4
    moveq #23,d0

input_tints2_0:
    move.l (a0)+,(a4)+
    dbra d0,input_tints2_0
    rts

output_projection2:
    lea PAL2+4000,a0
    lea 4198816,a4
    moveq #79,d0

output_tints2_0:
    move.l (a0)+,(a4)+
    dbra d0,output_tints2_0
    rts
