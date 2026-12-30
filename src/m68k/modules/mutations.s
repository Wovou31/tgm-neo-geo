; Maintain independent spark histories for the item animations.

jmp rain
    jmp tones_morph
    jmp edge_piece
    jmp draw_pair
    jmp pair_change
    jmp morph_preview_shadow
    jmp same_grid
    jmp background_grains

rain:
    move.l RNGFX,d0
    lea J1,a5
    lea $10a000,a4
    lea $6000(a6),a3
    adda.w #$2000,a3
    bsr rain_well
    lea J2,a5
    lea $10a100,a4
    lea $6400(a6),a3
    adda.w #$2000,a3
    bsr rain_well
    move.l d0,RNGFX
    rts

rain_well:
    cmpi.w #11,VIEW(a5)
    beq age_rain
    cmpi.w #14,VIEW(a5)
    bne end_morph

age_rain:
    move.w FLASH(a5),d7
    cmpi.w #64,d7
    bcc end_morph
    tst.w d7
    bne continue_rain
    move.l a4,a2
    moveq #23,d1

clean_rain:
    clr.l (a2)+
    dbra d1,clean_rain

continue_rain:
    moveq #15,d6

point_rain:
    move.w (a4),d1
    bmi rest_rain
    bne advance_rain
    cmpi.w #45,d7
    bcc omit_point
    jsr generate
    bsr launch_rain
    move.w d1,2(a4)
    jsr generate
    bsr launch_rain
    move.w d1,4(a4)
    move.w #1,(a4)
    bra omit_point

rest_rain:
    clr.w (a4)

omit_point:
    clr.w (a3)
    bra continue_point

advance_rain:
    move.w d1,(a3)
    subq.w #1,d1
    mulu #480,d1
    lea PATHS,a0
    adda.w d1,a0
    move.w 2(a4),d1
    move.l (a0,d1.w),d2
    move.w 4(a4),d1
    move.l (a0,d1.w),d3
    move.w d2,d4
    add.w d3,d4
    swap d2
    swap d3
    move.w d2,2(a3)
    move.w d3,4(a3)
    addq.w #1,(a4)
    cmpi.w #64,d4
    bcc continue_point
    move.w #-1,(a4)

continue_point:
    addq.w #6,a4
    addq.w #6,a3
    dbra d6,point_rain

end_morph:
    rts

launch_rain:
    move.l d0,d1
    swap d1
    andi.l #32767,d1
    divu #120,d1
    swap d1
    lsl.w #2,d1
    rts

tones_morph:
    move.l RNGFX,d0
    lea J1,a5
    bsr morph_player
    lea J2,a5
    bsr morph_player
    move.l d0,RNGFX
    rts

morph_player:
    cmpi.w #20,PH(a5)
    beq morph_visible
    cmpi.w #30,PH(a5)
    bne morph_preview

morph_visible:
    bsr tint_morph
    move.w d1,TONE_PIECE(a5)
    bsr tint_morph
    move.w d1,TONE_NEXT(a5)
    cmpi.w #16,VIEW(a5)
    beq end_morph
    bsr tint_morph
    move.w d1,TONE_SHADOW(a5)
    rts

morph_preview:
    bsr tint_morph
    move.w d1,TONE_NEXT(a5)
    rts

tint_morph:
    jsr generate
    move.l d0,d1
    swap d1
    andi.l #32767,d1
    divu #7,d1
    swap d1
    addq.w #2,d1
    rts

pair_change:
    move.w ANIM(a5),d0
    cmpi.w #2,d0
    bcs pair_yes
    beq pair_non
    move.w DURATION(a5),d1
    subi.w #51,d1
    cmp.w d1,d0
    beq pair_yes
    bcc pair_non
    subq.w #1,d0
    andi.w #7,d0
    cmpi.w #1,d0
    bls pair_yes

pair_non:
    moveq #1,d0
    rts

pair_yes:
    moveq #0,d0
    rts

draw_pair:
    cmpi.w #8,ACTIVE(a6)
    bne pair_launch
    cmpi.w #8,1024+ACTIVE(a6)
    bne pair_launch
    move.w ANIM(a6),d0
    cmp.w 1024+ANIM(a6),d0
    bcs pair_right_before
    cmpi.w #$7046,d7
    bne end_pair
    bra pair_launch

pair_right_before:
    cmpi.w #$7046,d7
    beq end_pair

pair_launch:
    move.w ANIM(a5),d0
    subq.w #2,d0
    bcs end_pair
    move.w d0,d1
    andi.w #7,d1
    beq pair_draw
    cmpi.w #7,d1
    beq pair_draw
    move.l a5,a0
    move.w a0,d1
    andi.w #1024,d1
    lea $10a200,a0
    tst.w (a0,d1.w)
    beq end_pair

pair_draw:
    move.w #PROJ1+80,d4
    move.w #BLOCKS1*64-1,d5
    moveq #-2,d6
    cmpi.w #$7046,d7
    beq pair_place
    move.w #PROJ2+80,d4
    move.w #BLOCKS2*64-1,d5
    moveq #2,d6

pair_place:
    move.w a5,d1
    andi.w #1024,d1
    lea $10a200,a0
    clr.w (a0,d1.w)
    move.w #1,INC
    move.w d4,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    moveq #31,d1
    moveq #0,d2

pair_remove:
    move.w d2,DATA
    dbra d1,pair_remove
    lsr.w #3,d0
    add.w d0,d0
    moveq #20,d1
    sub.w FXHEIGHT(a5),d1
    add.w d1,d0
    cmpi.w #20,d0
    bcs pair_light
    move.w DURATION(a5),d0
    subi.w #81,d0
    cmp.w ANIM(a5),d0
    bne end_pair
    jsr render_fall

end_pair:
    rts

pair_light:
    tst.w d6
    bmi pair_left
    addi.w #20,d0

pair_left:
    lsl.w #2,d0
    lea STRIPS_PAIRS,a0
    move.l (a0,d0.w),a1
    lea INKS_PAIRS,a4
    move.w (a1)+,d7

pair_metal:
    move.w 4(a1),d0
    subq.w #4,a1
    moveq #0,d2
    bsr pair_frame
    adda.w #10,a1
    dbra d7,pair_metal

pair_col:
    move.w (a1),d1
    beq end_pair
    lea (a5,d1.w),a0
    move.w (a0),d0
    beq pair_hollow
    move.w d0,d1
    andi.w #15,d0
    subq.w #1,d0
    btst #10,d1
    bne pair_symbol
    andi.w #$f0,d1
    cmpi.w #$20,d1
    bne pair_face
    moveq #8,d0

pair_face:
    move.l 12(a1),a2
    bsr pair_strokes
    bra pair_read

pair_strokes:
    lsl.w #2,d0
    tst.b -2(a0)
    bne pair_peak
    addq.w #1,d0

pair_peak:
    tst.b 32(a0)
    bne end_pair
    addq.w #2,d0
    rts

pair_hollow:
    lea (a0,d6.w),a3
    tst.w 32(a3)
    beq pair_coin
    addq.w #1,d0

pair_coin:
    tst.w -32(a3)
    beq pair_under
    addq.w #2,d0

pair_under:
    tst.w -32(a0)
    beq pair_on
    addq.w #4,d0

pair_on:
    tst.w 32(a0)
    beq pair_west
    addq.w #8,d0

pair_west:
    tst.w -2(a0)
    beq pair_east
    addi.w #16,d0

pair_east:
    tst.w d6
    bmi pair_pointer
    tst.w 2(a0)
    beq pair_pointer
    addi.w #32,d0

pair_pointer:
    move.l 8(a1),a2

pair_read:
    add.w d0,d0
    move.w (a2,d0.w),d0
    bsr pair_index

pair_continue:
    adda.w #20,a1
    bra pair_col

pair_index:
    move.w 2(a1),d2

pair_frame:
    andi.l #65535,d0
    addi.l #LAYERS_PAIRS,d0
    move.l d0,a2
    move.w (a2)+,d3

pair_plan:
    move.l (a4)+,a3
    move.w (a2)+,d1
    bsr pair_tile
    move.l (a2)+,a0
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    move.l (a0)+,(a3)+
    dbra d3,pair_plan
    rts

pair_tile:
    tst.w d2
    beq pair_sprite
    add.w d5,d2
    move.w d2,ADDR
    clr.w d2
    bra pair_ref

pair_sprite:
    move.w d4,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w 4(a1),DATA
    subi.w #$200,d0
    move.w d0,ADDR
    move.w 6(a1),DATA
    move.w d4,d0
    lsl.w #6,d0
    move.w d0,ADDR
    addq.w #1,d4

pair_ref:
    move.w d1,DATA
    move.w a3,d1
    lsl.w #3,d1
    ori.w #96,d1
    move.w d1,DATA
    rts

pair_symbol:
    move.w a5,d2
    andi.w #1024,d2
    lea $10a200,a2
    move.w #1,(a2,d2.w)
    subq.w #1,d0
    mulu #STRIDE_TINT,d0
    move.w d0,-(a7)
    move.w d1,d0
    andi.w #$1f0,d0
    lsr.w #4,d0
    subq.w #1,d0
    bsr pair_strokes
    lsl.w #2,d0
    move.l 16(a1),a2
    move.l (a2,d0.w),a2
    move.w (a2)+,d3
    move.w (a2)+,d0
    move.l ELAPSED,d1
    addq.l #1,d1
    divu #29,d1
    swap d1
    add.w d1,d0
    mulu #STRIDE_SHARD,d0
    move.w d0,-(a7)
    move.w 2(a1),d2
    move.l a4,-(a7)

pair_loop:
    move.l (a4)+,a3
    move.w (a2)+,d1
    bsr pair_tile
    dbra d3,pair_loop
    move.l (a2),a2
    move.l a1,-(a7)
    move.l 4(a7),a0
    lea PAIR_TINTS,a1
    adda.w 10(a7),a1
    lea PAIR_SHARD,a3
    adda.w 8(a7),a3
    move.w (a2)+,d3
    move.w d3,d2
    addq.w #1,d2

pair_next_local:
    move.l (a0)+,d0
    move.l d0,-(a7)
    moveq #14,d7
    cmpi.w #15,d2
    bcc pair_fifteen
    move.w d2,d7
    subq.w #1,d7

pair_fifteen:
    move.l a0,-(a7)
    move.l 4(a7),a0
    addq.w #2,a0

pair_color:
    move.w (a2)+,d1
    bmi pair_pulse
    move.w (a1,d1.w),(a0)+
    bra pair_next

pair_pulse:
    andi.w #32767,d1
    move.w (a3,d1.w),(a0)+

pair_next:
    dbra d7,pair_color
    move.l (a7)+,a0
    addq.w #4,a7
    subi.w #15,d2
    bgt pair_next_local
    move.l (a7)+,a1
    adda.w #8,a7
    bra pair_continue

morph_preview_shadow:
    cmpi.w #1,VIEW(a5)
    beq letters_preview
    cmpi.w #11,VIEW(a5)
    beq letters_preview
    cmpi.w #5,VIEW(a5)
    beq letters_preview
    cmpi.w #$250,RESERVED(a5)
    beq letters_preview
    cmpi.w #$220,RESERVED(a5)
    beq letters_preview
    cmpi.w #$220,SPECIAL(a5)
    beq letters_preview
    cmpi.w #$250,SPECIAL(a5)
    beq letters_preview
    cmpi.w #8,ACTIVE(a6)
    beq letters_preview
    cmpi.w #8,1024+ACTIVE(a6)
    beq letters_preview
    cmpi.w #13,ACTIVE(a6)
    beq letters_preview
    cmpi.w #13,1024+ACTIVE(a6)
    beq letters_preview
    cmpi.w #14,ACTIVE(a6)
    beq letters_preview
    cmpi.w #14,1024+ACTIVE(a6)
    beq letters_preview
    move.l a6,a2
    bsr letters_fade
    beq letters_preview
    lea 1024(a6),a2
    bsr letters_fade
    bne end_morph
    bra letters_preview

letters_fade:
    tst.w END_NEGA(a2)
    bne end_text_help
    cmpi.w #14,FXDATA(a2)
    rts

end_text_help:
    cmpi.w #7,FXDATA(a2)
    bne end_morph
    cmpi.w #8,USED(a2)
    rts

letters_preview:
    tst.b TWENTY
    beq tint_normal
    lea NEXT_OR,a2
    lea PAL_NEXT1,a3
    cmpi.w #BLOCKS1*64,d5
    beq letters_or
    lea PAL_NEXT2,a3

letters_or:
    move.w (a2)+,22(a3)
    move.w (a2)+,26(a3)
    move.w (a2)+,28(a3)

tint_normal:
    lea NEXT_GRAY1,a2
    move.w #12*128,d0
    move.w #115*256+96,d2
    move.w #BLOCKS1+23,d3
    cmpi.w #BLOCKS1*64,d5
    beq letters_normal
    lea NEXT_GRAY2,a2
    move.w #216*128,d0
    move.w #118*256+96,d2
    move.w #BLOCKS2+23,d3

letters_normal:
    move.w d3,d4
    addi.w #$8400,d4
    move.w d4,ADDR
    move.w d0,(a1)
    addi.w #2048,d0
    move.w d0,(a1)
    subi.w #$200,d4
    move.w d4,ADDR
    move.w #477*128+1,(a1)
    move.w #477*128+1,(a1)
    lsl.w #6,d3
    move.w d3,ADDR
    move.w (a2)+,(a1)
    move.w d2,(a1)
    addi.w #64,d3
    move.w d3,ADDR
    move.w (a2)+,(a1)
    move.w d2,(a1)

morph_preview_pick:
    cmpi.w #BLOCKS1*64,d5
    bne morph_preview_right
    lea MORPH_NEXT1,a4
    move.w #$222,PAL_NEXT1+20
    rts

morph_preview_right:
    lea MORPH_NEXT2,a4
    move.w #$111,PAL_NEXT2+20
    move.w #$8400+BLOCKS2+20,ADDR
    move.w #244*128,(a1)
    move.w #260*128,(a1)
    move.w #276*128,(a1)
    rts

same_grid:
    cmpi.w #110,PH(a5)
    bcc new_grid
    move.l a5,d0
    eori.l #$800,d0
    move.l d0,a0
    move.w VIEW(a5),d1
    cmp.w VIEW(a0),d1
    bne new_grid
    move.w ACTIVE(a5),d1
    cmp.w ACTIVE(a0),d1
    bne new_grid
    move.w MARK(a5),d1
    cmp.w MARK(a0),d1
    bne new_grid
    move.l XX(a5),d1
    cmp.l XX(a0),d1
    bne new_grid
    lea ROW(a5),a1
    lea ROW(a0),a2
    moveq #21,d2

compare_line:
    move.l (a1)+,d1
    cmp.l (a2)+,d1
    bne new_grid
    move.l (a1)+,d1
    cmp.l (a2)+,d1
    bne new_grid
    move.l (a1)+,d1
    cmp.l (a2)+,d1
    bne new_grid
    move.l (a1)+,d1
    cmp.l (a2)+,d1
    bne new_grid
    move.l (a1)+,d1
    cmp.l (a2)+,d1
    bne new_grid
    move.l (a1)+,d1
    cmp.l (a2)+,d1
    bne new_grid
    move.l (a1)+,d1
    cmp.l (a2)+,d1
    bne new_grid
    move.l (a1)+,d1
    cmp.l (a2)+,d1
    bne new_grid
    dbra d2,compare_line
    cmpi.w #40,PH(a5)
    bne copy_relief_local
    cmpi.w #40,PH(a0)
    bne copy_relief_local
    move.w #1,RELIEF_STABLE(a5)

copy_relief_local:
    lea $2000(a5),a1
    adda.w #$2000,a0
    moveq #19,d2

copy_relief:
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    dbra d2,copy_relief
    moveq #1,d0
    rts

new_grid:
    moveq #0,d0
    rts

background_grains:
    move.l a6,d0
    eori.l #$800,d0
    move.l d0,a0
    moveq #1,d0
    lea BROKEN1,a1
    lea GLASS_RAIN1,a2
    moveq #16,d4
    cmpi.w #11,VIEW(a0)
    beq glass_grains
    cmpi.w #14,VIEW(a0)
    beq glass_grains
    adda.w #1024,a0
    cmpi.w #11,VIEW(a0)
    beq background_right
    cmpi.w #14,VIEW(a0)
    bne background_rest

background_right:
    moveq #2,d0
    lea BROKEN2,a1
    lea GLASS_RAIN2,a2
    move.w #221,d4

glass_grains:
    move.w FLASH(a0),d3
    subq.w #2,d3
    beq glass_initial
    cmpi.w #63,d3
    bhi remaining_grains
    lea $106d80,a3
    move.w (a3)+,d1
    beq end_cleanup
    subq.w #1,d1

cleaned_cube:
    move.w (a3)+,d2
    lea (a2,d2.w),a4
    lea $107000,a5
    adda.w d2,a5
    cmpi.w #49,d3
    bcs net_cubes
    moveq #7,d5

net_blocks:
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    adda.w #140,a4
    adda.w #140,a5
    dbra d5,net_blocks
    bra continue_cleaned

net_cubes:
    moveq #14,d5

cleaned_cube_line:
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    adda.w #132,a4
    adda.w #132,a5
    dbra d5,cleaned_cube_line

continue_cleaned:
    dbra d1,cleaned_cube
    clr.w $106d80

end_cleanup:
    cmpi.w #11,VIEW(a0)
    bne resume_morph
    cmpi.w #58,d3
    bne resume_morph
    moveq #3,d0
    rts

resume_morph:
    cmpi.w #49,d3
    bcc return_piece
    cmpi.w #17,d3
    bhi background_rest
    cmpi.w #11,2(a1)
    beq flight_grain
    cmpi.w #14,2(a1)
    bne background_rest

flight_grain:
    tst.w (a1)
    beq background_rest
    rts

glass_initial:
    lea LETTERS_RAIN,a4
    tst.b TWENTY
    beq choice_text
    addq.w #6,a4

choice_text:
    move.l (a4)+,$106e00
    move.w (a4),$106e04
    clr.l $106de0
    lea $107000,a3
    moveq #122,d1

glass_row:
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    move.l (a2)+,(a3)+
    dbra d1,glass_row
    clr.w $106d80

remaining_grains:
background_rest:
    moveq #0,d0
    rts

return_piece:
    cmpi.w #20,PH(a0)
    bne background_rest
    cmpi.w #17,YY(a0)
    bcs background_rest
    move.w TONE_PIECE(a0),d7
    subq.w #2,d7
    cmpi.w #6,d7
    bhi background_rest
    mulu #144,d7
    lea PATTERN_RESUME,a5
    adda.w d7,a5
    lea TOP_RAIN1,a1
    cmpi.w #1,d0
    beq face_peak
    lea TOP_RAIN2,a1

face_peak:
    lea ROW+674(a0),a0
    lea $106d82,a3
    moveq #0,d6
    moveq #3,d7

face_line:
    moveq #9,d5

face_moving:
    move.w (a0)+,d1
    tst.b -2(a0)
    bne face_empty
    andi.w #127,d1
    subi.w #98,d1
    cmpi.w #6,d1
    bhi face_empty
    moveq #9,d1
    sub.w d5,d1
    lsl.w #3,d1
    lea (a1,d1.w),a2
    move.w 4(a2),d2
    add.w d6,d2
    move.w d2,(a3)+
    addq.w #1,$106d80
    lea $107000,a4
    adda.w d2,a4
    move.l a5,-(a7)
    moveq #7,d4
    tst.w d6
    bne face_input
    moveq #1,d4

face_input:
    tst.w 6(a2)
    beq face_narrow
    adda.w #1008,a5

face_wide:
    move.l (a5)+,(a4)+
    move.l (a5)+,(a4)+
    move.l (a5)+,(a4)+
    move.l (a5)+,(a4)+
    move.w (a5)+,(a4)+
    adda.w #146,a4
    dbra d4,face_wide
    bra end_face_morph

face_narrow:
    move.l (a5)+,(a4)+
    move.l (a5)+,(a4)+
    move.l (a5)+,(a4)+
    move.l (a5)+,(a4)+
    addq.w #2,a5
    adda.w #148,a4
    dbra d4,face_narrow

end_face_morph:
    move.l (a7)+,a5
    tst.w d6
    beq face_empty
    cmpi.w #1,d0
    bne face_empty
    tst.w (a0)
    bne face_empty
    adda.w #-1132,a4
    tst.w 6(a2)
    beq reflection_side
    addq.w #2,a4

reflection_side:
    moveq #6,d4

side_resume:
    move.w #LATERAL_RAIN,(a4)
    move.w #LATERAL_RAIN,2(a4)
    adda.w #164,a4
    dbra d4,side_resume

face_empty:
    dbra d5,face_moving
    adda.w #-52,a0
    addi.w #1312,d6
    dbra d7,face_line
    bra background_rest

edge_piece:
    move.w d7,-(a7)
    move.w #PROJ1+52,d4
    move.w #125*256+96,d3
    lea TOP_RAIN1,a2
    cmpi.w #$7386,d7
    bne top_input
    move.w #PROJ2+52,d4
    move.w #126*256+96,d3
    lea TOP_RAIN2,a2

top_input:
    move.w d4,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    moveq #0,d0
    move.w d0,DATA
    move.w d0,DATA
    cmpi.w #20,PH(a5)
    bne end_input
    cmpi.w #21,YY(a5)
    bne end_input
    lea ROW+674(a5),a0
    moveq #9,d7

top_cell:
    move.w (a0)+,d0
    tst.b -2(a0)
    bne top_next
    andi.w #127,d0
    subi.w #98,d0
    cmpi.w #6,d0
    bhi top_next
    move.w d4,d1
    lsl.w #6,d1
    move.w d1,ADDR
    move.w 2(a2),DATA
    move.w d3,DATA
    move.w d4,d1
    addi.w #$8400,d1
    move.w d1,ADDR
    move.w (a2),DATA
    subi.w #$200,d1
    move.w d1,ADDR
    move.w #473*128+1,DATA
    addq.w #1,d4

top_next:
    addq.w #8,a2
    dbra d7,top_cell

end_input:
    move.w (a7)+,d7
    rts
