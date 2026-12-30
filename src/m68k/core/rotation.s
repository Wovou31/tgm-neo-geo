; Turn the field and select the projected faces for 180 FIELD.

HALF_ACTIVE = $106060

angle_half:
    move.w FLASH(a5),d0
    cmpi.w #52,d0
    bcs do_return
    cmpi.w #131,d0
    bcs movement_half
    tst.w CONSTR(a5)
    bne do_return

movement_half:
    move.w #22,VIEW(a5)
    rts

compose_half:
    move.w FLASH(a5),d0
    subi.w #52,d0
    cmpi.w #31,d0
    bls choice_half
    cmpi.w #52,d0
    bcs do_return
    cmpi.w #58,d0
    bhi do_return
    cmpi.w #55,d0
    bls bounce_half
    cmpi.w #56,d0
    bne reverse_half
    moveq #33,d0
    bra choice_half

bounce_half:
    subi.w #20,d0
    bra choice_half

reverse_half:
    moveq #31,d0

choice_half:
    move.w #3,$2ffff0
    lea POSES_HALF1,a1
    cmpi.w #$7046,d7
    beq continue_half
    lea POSES_HALF2,a1

continue_half:
    lsl.w #3,d0
    adda.w d0,a1
    move.l (a1)+,a2
    move.l (a1),a3
    bsr bank_half
    lea $7000(a6),a4
    cmpi.w #$7046,d7
    beq memory_half
    adda.w #4096,a4

memory_half:
    move.l a2,1200(a4)
    lea 1296(a2),a1
    adda.w #1696,a2
    moveq #0,d6
    cmpi.w #9,ACTIVE(a5)
    bne all_cells
    move.w #129,d6

all_cells:
    move.w #199,d5
    lea ROW(a5),a0
    move.l a0,d4

cell_half:
    move.l d4,a0
    adda.w (a2)+,a0
    moveq #0,d0
    move.w (a0),d2
    beq empty_half
    tst.b -2(a0)
    beq right_half
    moveq #2,d0

right_half:
    tst.b 2(a0)
    beq above_half
    addq.w #4,d0

above_half:
    tst.b 32(a0)
    beq below_half
    addq.w #8,d0

below_half:
    tst.b -32(a0)
    beq palette_half
    ori.w #16,d0

palette_half:
    andi.w #15,d2
    cmpi.w #1,d2
    bhi block_half
    moveq #14,d2

block_half:
    lsl.w #8,d2
    ori.w #96,d2
    move.w (a2)+,d1
    addq.w #2,a2
    bra pattern_half

empty_half:
    move.b -2(a0),d3
    or.b 2(a0),d3
    or.b 32(a0),d3
    or.b -32(a0),d3
    bne sides_half
    addq.w #4,a2
    addq.w #2,a1
    tst.w d6
    bne other_cell
    move.w d0,800(a4)
    move.w #14*256+96,400(a4)
    move.w d0,(a4)+
    bra other_cell

sides_half:
    move.b -2(a0),d3
    addq.b #1,d3
    cmpi.b #2,d3
    bcs empty_right
    moveq #2,d0

empty_right:
    move.b 2(a0),d3
    addq.b #1,d3
    cmpi.b #2,d3
    bcs empty_above
    addq.w #4,d0

empty_above:
    tst.b 32(a0)
    beq empty_below
    addq.w #8,d0

empty_below:
    move.b -32(a0),d3
    addq.b #1,d3
    cmpi.b #2,d3
    bcs outline_half
    ori.w #16,d0

outline_half:
    move.w #14*256+96,d2
    addq.w #2,a2
    move.w (a2)+,d1

pattern_half:
    add.w d1,d0
    move.w (a3,d0.w),d1
    move.w (a1)+,d3
    tst.w d6
    beq grid_single
    tst.w d1
    beq other_cell
    move.w -402(a1),1204(a4)
    move.w d3,800(a4)
    move.w d2,400(a4)
    move.w d1,(a4)+
    subq.w #1,d6
    beq ready_half
    bra other_cell

grid_single:
    tst.w d1
    bne visible_half
    moveq #0,d3

visible_half:
    move.w d3,800(a4)
    move.w d2,400(a4)
    move.w d1,(a4)+

other_cell:
    dbra d5,cell_half
    tst.w d6
    beq ready_half
    adda.w #800,a4
    subq.w #1,d6
    moveq #0,d0

hidden_double:
    move.w d0,(a4)+
    dbra d6,hidden_double

ready_half:
    move.w #0,$2ffff0
    rts

bank_half:
    cmpi.w #THRESHOLD_HALF,FLASH(a5)
    bcc do_return
    move.l a5,d0
    andi.w #1024,d0
    bne bank_right
    move.w #1,$2ffff0
    rts

bank_right:
    move.w #2,$2ffff0
    rts

show_half:
    adda.w #HALF_ACTIVE-$100150,a3
    tst.w (a3)
    beq enter_half
    move.w FLASH(a5),d0
    cmpi.w #83,d0
    bls frame_half
    cmpi.w #104,d0
    bcs do_return
    cmpi.w #110,d0
    bhi do_return
    bra frame_half

enter_half:
    move.w d5,(a3)
    cmpi.w #9,ACTIVE(a5)
    bne enter_plan
    move.w #-1,(a3)
    bsr hide_grid

enter_plan:
    bsr switch_plan
    lea MOVING_PAL+(PALETTE_G-157)*32,a0
    lea $400000+PALETTE_G*32,a1
    cmpi.w #PROJ1,d5
    beq background_half
    lea MOVING_PAL+(PALETTE_D-157)*32,a0
    lea $400000+PALETTE_D*32,a1

background_half:
    bsr copy_32
    bsr copy_32
    move.w #3,$2ffff0
    lea TONES_HALF,a0
    lea $400000+141*32,a1
    moveq #79,d2
    cmpi.w #PROJ2,d5
    beq colors_half
    lea $400000+16*32,a1
    moveq #63,d2
    bsr word_optical
    lea $400000+29*32,a1
    moveq #15,d2

colors_half:
    bsr word_optical

frame_half:
    move.w #3,$2ffff0
    move.w #1,INC
    lea DATA,a1
    move.w #BLOCKS1,d6
    move.w #PROJ2+48,d7
    moveq #0,d4
    move.w #125*128,d3
    lea PAL_NEXT1-2,a4
    lea $7000(a6),a3
    cmpi.w #PROJ1,d5
    bne other_half
    cmpi.w #9,ACTIVE(a5)
    bne markers_half
    move.w #367,d7
    bra markers_half

other_half:
    adda.w #4096,a3
    move.w #BLOCKS2,d6
    move.w #374,d7
    cmpi.w #9,ACTIVE(a5)
    beq double_right
    move.w #PROJ1+48,d5
    move.w #PROJ2,d7

double_right:
    move.w #208*128,d4
    move.w #147*128,d3
    lea PAL_NEXT2-2,a4

markers_half:
    move.l 1200(a3),a2
    move.w NX(a5),d0
    subq.w #2,d0
    move.w d0,d1
    lsl.w #5,d0
    lea TONES_HALF+320,a0
    adda.w d0,a0
    moveq #7,d2

tones_preview_half:
    move.l (a0)+,(a4)+
    dbra d2,tones_preview_half
    bsr bank_half
    lea 616(a2),a0
    mulu #40,d1
    adda.w d1,a0
    move.w d6,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    moveq #6,d1

x_background_half:
    move.w d4,(a1)
    addi.w #2048,d4
    dbra d1,x_background_half
    move.w d6,d0
    addq.w #7,d0
    move.w d5,d2
    addq.w #1,d2
    cmpi.w #BLOCKS1,d6
    beq markers_before
    move.w d0,d4
    move.w d2,d0
    move.w d4,d2

markers_before:
    move.l d0,a4
    addi.w #$8400,d0
    move.w d0,ADDR
    moveq #2,d1

x_center_half:
    move.w d3,(a1)
    addi.w #2048,d3
    dbra d1,x_center_half
    move.w d6,d0
    addi.w #$8200+24,d0
    move.w d0,ADDR
    move.w #0,(a1)
    move.w d5,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    cmpi.w #BLOCKS1,d6
    bne front_gauge
    move.w #109*128,d3

front_gauge:
    move.w d3,(a1)
    move.w d2,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a0)+,d4
    moveq #2,d1

x_preview_half:
    move.w d4,(a1)
    addi.w #2048,d4
    dbra d1,x_preview_half
    subi.w #$200,d0
    move.w d0,ADDR
    move.w (a0)+,d1
    move.w d1,(a1)
    move.w d1,(a1)
    move.w d1,(a1)
    move.w d2,d0
    lsl.w #6,d0
    moveq #2,d1

preview_half:
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addi.w #64,d0
    dbra d1,preview_half
    move.l a2,a0
    move.w d6,d0
    lsl.w #6,d0
    moveq #6,d1
    bsr strips_half
    move.l a4,d0
    lsl.w #6,d0
    moveq #2,d1
    bsr strips_half
    move.w d5,d0
    lsl.w #6,d0
    moveq #0,d1
    bsr strips_half
    move.w d5,d0
    addi.w #$8200,d0
    move.w d0,ADDR
    lea 2896(a2),a0
    move.w 20(a0),(a1)
    move.w d6,d0
    addi.w #$8200,d0
    move.w d0,ADDR
    moveq #6,d1

y_background_half:
    move.w (a0)+,(a1)
    dbra d1,y_background_half
    move.l a4,d0
    addi.w #$8200,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    cmpi.w #9,ACTIVE(a5)
    bne stack_half
    cmpi.w #52,FLASH(a5)
    bne stack_half
    cmpi.w #PROJ1,d5
    beq proj_end
    bsr stack_half
    move.w #1,INC
    move.l a6,a5
    lea $7000(a6),a3
    move.w #BLOCKS1,d6
    move.w #PROJ1,d5
    move.w #367,d7

stack_half:
    addi.w #10,d6
    addq.w #4,d5
    lea 1204(a3),a0
    cmpi.w #9,ACTIVE(a5)
    beq copy_x
    lea 896(a2),a0

copy_x:
    move.w #$8400,d3
    bsr registers_half
    lea 800(a3),a0
    move.w #$8200,d3
    bsr registers_half
    move.w #64,INC
    move.l a3,a0
    lsl.w #6,d6
    lsl.w #6,d5
    lsl.w #6,d7
    moveq #0,d3
    bsr tiles_half
    lea 400(a3),a0
    moveq #1,d3
    bsr tiles_half
    bra proj_end

strips_half:
    move.w d0,ADDR
    moveq #3,d2

tile_background_half:
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    dbra d2,tile_background_half
    addi.w #64,d0
    dbra d1,strips_half
    rts

registers_half:
    move.w #367,d4
    bra write_half

tiles_half:
    move.w #367*64,d4

write_half:
    cmpi.w #9,ACTIVE(a5)
    bne simple_half
    move.w d5,d0
    add.w d3,d0
    move.w d0,ADDR
    moveq #26,d2
    bsr four_half
    move.w d7,d0
    add.w d3,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    moveq #0,d2
    bsr four_half
    move.w d6,d0
    add.w d3,d0
    move.w d0,ADDR
    bra fourteen_half

simple_half:
    move.w d6,d0
    add.w d3,d0
    move.w d0,ADDR
    bsr fourteen_half
    move.w d5,d0
    add.w d3,d0
    move.w d0,ADDR
    moveq #26,d2
    cmpi.w #PROJ1,HALF_ACTIVE
    beq first_lot
    moveq #14,d2

first_lot:
    bsr four_half
    move.w d7,d0
    add.w d3,d0
    move.w d0,ADDR
    moveq #15,d2
    cmpi.w #PROJ1,HALF_ACTIVE
    beq second_lot
    moveq #27,d2

second_lot:
    bsr four_half
    move.w d4,d0
    add.w d3,d0
    move.w d0,ADDR

fourteen_half:
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    moveq #2,d2

four_half:
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    dbra d2,four_half
    rts

sort_half:
    adda.w #HALF_ACTIVE-$100150,a3
    move.w (a3),d7
    clr.w (a3)
    bsr switch_plan
    cmpi.w #PROJ1,d5
    bne sort_half2
    bsr output_projection1
    lea PAL2+(115-16)*32+22,a0
    lea PAL_NEXT1+20,a4
    move.w #PROJ2+48,d3
    bra clear_half

sort_half2:
    bsr output_projection2
    lea PAL2+(118-16)*32+22,a0
    lea PAL_NEXT2+20,a4
    move.w #PROJ1+48,d3

clear_half:
    bsr restore_next
    move.w #1,INC
    move.w d5,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    moveq #13,d2
    moveq #0,d0

sort_eight:
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    dbra d2,sort_eight
    tst.w d7
    bpl sort_simple
    move.w #$8200+367,d3
    cmpi.w #PROJ1,d5
    beq remove_double
    addq.w #7,d3

remove_double:
    move.w d3,ADDR
    moveq #6,d2
    bsr remove_half
    move.w #32,INC
    rts

sort_simple:
    addi.w #$8200,d3
    move.w d3,ADDR
    moveq #63,d2
    bsr remove_half
    move.w #$8200+367,ADDR
    moveq #13,d2
    bsr remove_half
    move.w #32,INC
    rts

remove_half:
    move.w d0,(a1)
    dbra d2,remove_half
    rts
