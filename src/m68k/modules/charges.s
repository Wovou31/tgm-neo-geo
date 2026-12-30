; Draw charged NEXT pieces and update the foreground chains.

jmp show_double
    jmp show_steel
    jmp light_charge
    jmp grains_metal
    jmp light_cube_local
    jmp input_piece
    jmp spiral_roll
    jmp prepare_reserve
    jmp reflection_spiral
    jmp cubes_separate
BUFFER_RESERVE = $10e500

grains_metal:
    lea METAL_RESERVE1,a1
    move.w a0,d1
    andi.w #1024,d1
    beq reserve_left
    lea METAL_RESERVE2,a1

reserve_left:
    move.w NX(a0),d1
    subq.w #2,d1
    lsl.w #2,d1
    move.l (a1,d1.w),a1
    lea $109000-1296,a2
    move.w (a1)+,d2

hit_metal:
    move.w (a1)+,d1
    move.w (a1)+,(a2,d1.w)
    dbra d2,hit_metal
    rts

show_steel:
    lea STEEL_NEXT1,a4
    cmpi.w #BLOCKS1*64,d5
    beq steel_ready
    lea STEEL_NEXT2,a4

steel_ready:
    jmp preview_without_item

show_double:
    move.w d5,d0
    lsr.w #6,d0
    addi.w #$8200+20,d0
    move.w d0,ADDR
    moveq #0,d0
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    lea DOUBLE_NEXT1,a4
    move.w #PROJ1+80,d1
    cmpi.w #BLOCKS1*64,d5
    bne double_j2
    move.w #$7fff,PAL_NEXT1+20
    move.w #$222,PAL_NEXT1+24
    move.w #1,$10e400
    bra double_ready

double_j2:
    move.w #$7fff,PAL_NEXT2+20
    move.w #1,$10e402
    move.w #$111,PAL_NEXT2+24
    lea DOUBLE_NEXT2,a4
    move.w #PROJ2+80,d1

double_ready:
    move.w d1,d0
    lsl.w #6,d1
    subi.w #1280,d1
    jmp place_double

light_charge:
    move.l a6,a5
    move.w #PROJ1,d6
    moveq #0,d4
    cmpi.w #1,VIEW(a5)
    beq begin_charge
    adda.w #1024,a5
    move.w #PROJ2,d6
    move.w #65,d4
    cmpi.w #1,VIEW(a5)
    bne end_charge

begin_charge:
    move.w FLASH(a5),d0
    subq.w #1,d0
    cmpi.w #65,d0
    bhi end_charge
    move.w #1,INC
    lea ADDR,a2
    lea DATA,a3
    lea $400000,a4
    move.w d6,d1
    addi.w #$8200+56,d1
    move.w d1,(a2)
    moveq #23,d2
    moveq #0,d3

clear_charge:
    move.w d3,(a3)
    dbra d2,clear_charge
    addi.w #29,d1
    move.w d1,(a2)
    moveq #22,d2

clear_charge_end:
    move.w d3,(a3)
    dbra d2,clear_charge_end
    cmpi.w #65,d0
    beq render_charge
    move.l BUFFER_RESERVE,a0
    move.w d6,d5
    addi.w #56,d5
    bsr tones_charge
    addi.w #97,d6
    move.w d6,d5
    lea BUFFER_RESERVE+8,a0
    bsr tones_continuous
    move.w #32,INC

end_charge:
    rts

render_charge:
    move.w #32,INC
    jmp render_fall

tones_charge:
    move.w (a0)+,d7
    beq end_charge
    subq.w #1,d7
    move.w d6,d4
    addi.w #80,d4
    bra sprite_charge

tones_continuous:
    move.w (a0)+,d7
    beq end_charge
    subq.w #1,d7
    moveq #0,d4

sprite_charge:
    cmp.w d4,d5
    bne xcoord_charge
    addq.w #5,d5

xcoord_charge:
    move.w d5,d0
    addi.w #$8400,d0
    move.w d0,(a2)
    move.w (a0)+,(a3)
    subi.w #$200,d0
    move.w d0,(a2)
    move.w (a0)+,(a3)
    move.w d5,d0
    lsl.w #6,d0
    move.w d0,(a2)
    move.w (a0)+,(a3)
    move.w (a0)+,(a3)
    move.w (a0)+,d0
    lea (a4,d0.w),a5
    addq.w #2,a5
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.w (a0)+,(a5)
    addq.w #1,d5
    dbra d7,sprite_charge
    rts

light_cube_local:
    move.w FLASH(a5),d1
    subq.w #2,d1
    cmpi.w #24,d1
    bcc return_cube
    lea REFLECTIONS_RED,a1
    tst.b TWENTY
    bne cube_fast
    adda.w #12288,a1

cube_fast:
    lsl.w #5,d1
    lsl.w #4,d1
    adda.w d1,a1
    move.w 6(a0),d0
    lsr.w #7,d0
    move.w #482,d1
    sub.w d0,d1
    cmpi.w #64,d1
    bcc return_cube
    andi.w #60,d1
    lsl.w #4,d1
    move.w 4(a0),d0
    lsr.w #7,d0
    addq.w #4,d0
    cmpi.w #PROJ2+108,d5
    bcs cube_lit
    subi.w #203,d0

cube_lit:
    cmpi.w #128,d0
    bcc return_cube
    lsr.w #2,d0
    add.w d0,d0
    add.w d0,d1
    lsr.w #1,d1
    moveq #0,d0
    move.b (a1,d1.w),d0
    beq return_cube
    mulu #84,d0
    move.w d0,d1
    move.w d2,d0
    lsr.w #8,d0
    subi.w #244,d0
    cmpi.w #7,d0
    bcc return_cube
    mulu #12,d0
    add.w d0,d1
    lea TINTS_RED,a1
    adda.w d1,a1
    move.w d5,d2
    sub.w d4,d2
    addi.w #229,d2
    move.w d2,d0
    lsl.w #5,d0
    lea $400002,a2
    adda.w d0,a2
    move.l (a1)+,(a2)+
    move.l (a1)+,(a2)+
    move.l (a1)+,(a2)+
    lsl.w #8,d2
    ori.w #112,d2

return_cube:
    rts

input_piece:
    move.w #PROJ1+80,d3
    lea INPUT_PIECE1,a2
    cmpi.w #BLOCKS1*64,d5
    bne input_high_j2
    move.l #$7fff7000,PAL_ACTIVE1+18
    bra input_high

input_high_j2:
    move.l #$7fff7000,PAL_ACTIVE2+18
    move.w #PROJ2+80,d3
    lea INPUT_PIECE2,a2

input_high:
    move.w d3,d0
    addi.w #$8200,d0
    move.w d0,ADDR
    moveq #0,d0
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    cmpi.w #20,PH(a5)
    bne end_input_charge
    cmpi.w #20,YY(a5)
    bcs end_input_charge
    move.w PI(a5),d0
    subq.w #2,d0
    lsl.w #2,d0
    add.w RT(a5),d0
    mulu #6,d0
    lea ENTRIES,a3
    adda.w d0,a3
    move.w (a3)+,d4
    beq end_input_charge
    subq.w #1,d4
    cmpi.w #$250,SPECIAL(a5)
    beq large_top
    cmpi.w #21,YY(a5)
    bne end_input_charge
    bra input_col

large_top:
    adda.w #160,a2
    cmpi.w #21,YY(a5)
    bne input_col
    adda.w #160,a2

input_col:
    move.w (a3)+,d0
    cmpi.w #$250,SPECIAL(a5)
    bne simple_col
    add.w d0,d0
    subq.w #2,d0

simple_col:
    add.w XX(a5),d0
    subq.w #1,d0
    cmpi.w #10,d0
    bcc end_input_charge
    lsl.w #4,d0
    lea (a2,d0.w),a0
    bsr input_draw
    cmpi.w #$250,SPECIAL(a5)
    bne input_next
    bsr input_draw

input_next:
    dbra d4,input_col

end_input_charge:
    rts

input_draw:
    move.w d3,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w d3,d0
    lsl.w #6,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addq.w #1,d3
    rts

prepare_reserve:
    move.l a6,d0
    eori.l #$800,d0
    move.l d0,a5
    moveq #0,d4
    cmpi.w #13,VIEW(a5)
    beq indices_roll
    cmpi.w #13,1024+VIEW(a5)
    bne lookup_charge
    lea 1024(a5),a5
    moveq #42,d4

indices_roll:
    move.w FLASH(a5),d0
    subq.w #1,d0
    cmpi.w #42,d0
    bcc end_charge
    add.w d4,d0
    lsl.w #2,d0
    lea SPIRAL,a0
    move.l (a0,d0.w),a1
    move.l (a1)+,BUFFER_RESERVE
    move.l (a1)+,BUFFER_RESERVE+4
    bra expand_reserve

lookup_charge:
    cmpi.w #1,VIEW(a5)
    beq indices_red
    lea 1024(a5),a5
    cmpi.w #1,VIEW(a5)
    bne end_charge
    moveq #65,d4

indices_red:
    move.w FLASH(a5),d0
    subq.w #1,d0
    cmpi.w #65,d0
    bcc end_charge
    tst.b TWENTY
    bne index_charge
    addi.w #130,d4

index_charge:
    add.w d4,d0
    lsl.w #2,d0
    lea CHARGES_RED,a0
    move.l (a0,d0.w),a1
    move.l (a1)+,BUFFER_RESERVE

expand_reserve:
    move.w NX(a5),d0
    subq.w #2,d0
    lsl.w #2,d0
    move.l (a1,d0.w),a0
    lea BUFFER_RESERVE+8,a5
    move.w (a0)+,d7
    move.w d7,(a5)+
    beq end_charge
    subq.w #1,d7
    move.l (a0)+,a1

sprite_reserve:
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.w (a0)+,(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    moveq #0,d0
    move.b (a0)+,d0
    add.w d0,d0
    move.w (a1,d0.w),(a5)+
    addq.w #1,a0
    dbra d7,sprite_reserve
    rts

spiral_roll:
    move.l a6,a5
    move.w #PROJ1+52,d6
    moveq #0,d4
    cmpi.w #13,VIEW(a5)
    beq time_spiral
    lea 1024(a6),a5
    move.w #PROJ2+52,d6
    moveq #42,d4

time_spiral:
    move.w FLASH(a5),d0
    subq.w #1,d0
    cmpi.w #42,d0
    bhi end_charge
    move.w #1,INC
    lea ADDR,a2
    lea DATA,a3
    lea $400000,a4
    move.w d6,d1
    addi.w #$8200,d1
    move.w d1,(a2)
    moveq #55,d2
    moveq #0,d3

remove_spiral:
    move.w d3,(a3)
    dbra d2,remove_spiral
    cmpi.w #42,d0
    beq render_charge
    move.l BUFFER_RESERVE,a0
    move.l BUFFER_RESERVE+4,d3
    move.w d6,d5
    bsr tones_continuous
    tst.b TWENTY
    bne shape_spiral
    tst.l d3
    beq shape_spiral
    move.l d3,a0
    bsr tones_continuous

shape_spiral:
    lea BUFFER_RESERVE+8,a0
    bsr tones_continuous
    move.w #32,INC
    rts

reflection_spiral:
    move.w FLASH(a5),d0
    subq.w #2,d0
    cmpi.w #41,d0
    bcc return_cube
    lsl.w #2,d0
    lea CUBES_SPIRAL,a1
    move.l (a1,d0.w),d0
    beq return_cube
    move.l d0,a1
    move.w (a1)+,d1
    subq.w #1,d1

lookup_reflection:
    move.w 2(a0),d0
    cmp.w (a1),d0
    bne other_reflection
    move.l 4(a0),d0
    cmp.l 2(a1),d0
    beq reflection_found

other_reflection:
    adda.w #14,a1
    dbra d1,lookup_reflection
    rts

reflection_found:
    move.w d2,d0
    lsr.w #8,d0
    subi.w #244,d0
    cmpi.w #7,d0
    bcc return_cube
    mulu #30,d0
    move.w 6(a1),2(a0)
    move.w d5,d2
    sub.w d4,d2
    addi.w #239,d2
    move.w d2,d1
    lsl.w #8,d2
    or.w 8(a1),d2
    move.l 10(a1),a1
    adda.w d0,a1
    lsl.w #5,d1
    lea $400002,a2
    adda.w d1,a2
    move.l (a1)+,(a2)+
    move.l (a1)+,(a2)+
    move.l (a1)+,(a2)+
    move.l (a1)+,(a2)+
    move.l (a1)+,(a2)+
    move.l (a1)+,(a2)+
    move.l (a1)+,(a2)+
    move.w (a1)+,(a2)
    rts
FACES_RAM = $10e700

cubes_separate:
    moveq #1,d0
    cmpi.w #9,ACTIVE(a5)
    beq return_cube
    cmpi.w #13,ACTIVE(a5)
    beq return_cube
    lea -60(a4),a2
    move.w d6,d1

check_faces:
    cmpi.w #18*RANK_LEAD,(a2)
    bcs return_cube
    addq.w #8,a2
    dbra d1,check_faces
    move.w #1,-24(a4)
    move.w d3,d0
    mulu #80,d0
    cmpi.w #PROJ2+108,d5
    bcs pick_faces
    addi.w #80*AGES_LEAD,d0

pick_faces:
    lea FACES_ROLL,a3
    adda.w d0,a3
    move.l a4,a0
    move.w d5,d4
    lea FACES_RAM,a4
    move.w d6,d7

split_cube:
    move.w 2(a0),-(a7)
    move.w 8(a0),d2
    bsr reflection_spiral
    move.w (a7)+,d3
    add.w d3,d3
    move.w d6,d0
    sub.w d7,d0
    add.w d0,d0
    move.l a0,a1
    neg.w d0
    adda.w d0,a1
    neg.w d0
    moveq #0,d1
    move.w -58(a1),d1
    subq.w #2,d1
    divu #3,d1
    add.w d1,d1
    cmpi.w #19*RANK_LEAD,-60(a1)
    bne choice_layer
    addi.w #40,d1

choice_layer:
    lea (a3,d1.w),a1
    add.w (a1)+,d3
    lsr.w #1,d0
    move.w (a1),d1
    andi.w #255,d1
    andi.w #$ff00,d2
    or.w d1,d2
    move.w (a1),d1
    lsr.w #8,d1
    add.w d1,d0
    move.w d0,(a4)+
    move.w d3,(a4)+
    move.l 4(a0),(a4)+
    move.w d2,(a4)+
    addq.w #4,d0
    addq.w #1,d3
    move.w d0,(a4)+
    move.w d3,(a4)+
    move.l 4(a0),(a4)+
    move.w d2,(a4)+
    addq.w #1,d5
    adda.w #10,a0
    dbra d7,split_cube
    add.w d6,d6
    addq.w #1,d6
    move.w d6,d7
    lea FACES_RAM,a0

draw_plan:
    move.w (a0),d0
    lea FACES_RAM,a1
    move.w d6,d3
    move.w #367,d5

rank_plan:
    cmp.w (a1),d0
    bcc retreat_plan
    addq.w #1,d5

retreat_plan:
    adda.w #10,a1
    dbra d3,rank_plan
    move.w 8(a0),d2
    move.w 2(a0),d0
    jsr display_face
    adda.w #10,a0
    dbra d7,draw_plan
    moveq #0,d0
    rts
