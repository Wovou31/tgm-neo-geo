; Advance the random sequence and update line-clear fragments.

random_scene:
    cmpi.w #14,J1+VIEW
    beq tones_mutation
    cmpi.w #14,J2+VIEW
    bne scene_normal

tones_mutation:
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+6
    move.w #0,$2ffff0
    rts

scene_normal:
    move.l RNGFX,d0
    moveq #0,d6
    lea J1,a5
    bsr count_piece
    cmpi.b #2,PLAYERS
    bne shuffle
    tst.b FINISH
    beq shots_dual
    cmpi.w #110,J1+PH
    bcs shots_dual_without_well
    cmpi.w #110,J2+PH
    bcc do_return
    bra shots_dual_without_well

shots_dual:
    addq.w #1,d6

shots_dual_without_well:
    lea J2,a5
    bsr count_piece

shuffle:
    bsr generate
    dbra d6,shuffle
    move.l d0,RNGFX
    rts

count_piece:
    cmpi.w #20,PH(a5)
    beq count_two
    cmpi.w #30,PH(a5)
    bne do_return

count_two:
    addq.w #1,d6
    cmpi.w #16,VIEW(a5)
    beq do_return
    cmpi.b #2,PLAYERS
    beq shadow_random
    cmpi.w #100,LV(a5)
    bcc do_return

shadow_random:
    addq.w #1,d6
    rts

save_cubes:
    move.w COUNT(a5),d0
    cmpi.w #4,d0
    bcc do_return
    tst.w d0
    bne group_next
    move.w RELEASED,RESUME_CUBES(a5)

group_next:
    lea SHARDS1,a2
    cmpi.l #J1,FOE(a5)
    bne append_cubes
    lea SHARDS2,a2

append_cubes:
    mulu #42,d0
    adda.w d0,a2
    moveq #19,d0
    sub.w d7,d0
    mulu #3280,d0
    move.w d0,(a2)+
    lea 20(a0),a1
    moveq #-2,d4
    cmpi.l #J1,FOE(a5)
    bne copy_tints
    lea 2(a0),a1
    moveq #2,d4

copy_tints:
    moveq #9,d6

color_cube:
    move.w (a1),d1
    adda.w d4,a1
    move.w d1,d0
    andi.w #15,d0
    tst.w USED(a5)
    beq ink_cube
    btst #10,d1
    beq ash
    bsr center_radius
    bra ink_cube

ash:
    moveq #1,d0

ink_cube:
    addi.w #TINT_CUBES-1,d0
    lsl.w #8,d0
    tst.w d4
    bmi tint_j1
    ori.w #16,d0

tint_j1:
    move.w d0,(a2)+
    addq.w #2,a2
    dbra d6,color_cube
    cmpi.b #1,PLAYERS
    beq do_return
    move.w d4,d3
    add.w d3,d3
    moveq #0,d4
    tst.w RELEASED
    beq direction_draws
    subq.w #1,RELEASED
    neg.w d3
    cmpi.w #16,VIEW(a5)
    bne direction_draws
    move.w COUNT(a5),d4
    lea -38(a2),a1

direction_draws:
    tst.w d3
    bpl begin_draws
    adda.w #-2,a2
    bra random_cube

begin_draws:
    adda.w #-38,a2

random_cube:
    moveq #9,d6
    move.l RNGFX,d0

speed_cube:
    bsr generate
    move.l d0,d1
    swap d1
    andi.l #32767,d1
    divu #4608,d1
    swap d1
    move.w d1,(a2)
    adda.w d3,a2
    dbra d6,speed_cube
    move.l d0,RNGFX
    tst.w d4
    beq do_return

order_ranks:
    moveq #9,d6

order_speeds:
    move.w (a1),d0
    move.w -42(a1),(a1)
    move.w d0,-42(a1)
    addq.l #4,a1
    dbra d6,order_speeds
    adda.w #-82,a1
    subq.w #1,d4
    bne order_ranks
    rts

draw_flights:
    move.w #1,INC
    lea DATA,a1
    move.l a6,a5
    lea REMAINING1,a2
    lea SHARDS1,a4
    lea CUBES_SOLO,a3
    move.w #PROJ1,d5
    cmpi.b #2,PLAYERS
    bne flight_solo
    lea CUBES_LEFT,a3
    bsr flight
    lea 1024(a6),a5
    lea REMAINING2,a2
    lea SHARDS2,a4
    lea CUBES_RIGHT,a3
    move.w #PROJ2,d5

flight_solo:
    bra flight

particles:
    tst.b FINISH
    bne flight_regular
    tst.w REFLECTION
    beq flight_regular
    move.w #1,INC
    lea DATA,a1
    bra after_flight

flight_regular:
    bsr draw_flights

after_flight:
    tst.w BACKDROP_ACTIVE
    bne end_flights
    bsr reflection_timer
    move.w REMAINING1,d0
    add.w REMAINING2,d0
    moveq #0,d1
    cmpi.w #20,d0
    bls under_timer
    tst.w REMAINING1
    beq flight_right
    cmpi.w #16,WAIT(a6)
    bls few_detail

flight_right:
    tst.w REMAINING2
    beq under_timer
    cmpi.w #16,1024+WAIT(a6)
    bhi under_timer

few_detail:
    moveq #1,d1
    cmpi.w #50,d0
    bls under_timer
    moveq #2,d1

under_timer:
    tst.l $100150
    beq check_clock
    cmpi.w #18,VIEW(a6)
    bne check_clock
    cmpi.w #3,1024+VIEW(a6)
    bne check_clock
    moveq #1,d1

check_clock:
    tst.w CLOCK
    beq check_detail
    moveq #3,d1

check_detail:
    cmp.w $10016a,d1
    beq end_flights
    move.w d1,$10016a
    move.w #$8200+BACKDROP,ADDR
    move.w #(496-202)*128+2,d0
    cmpi.w #3,d1
    bne detail_first
    moveq #0,d0

detail_first:
    moveq #7,d7

detail_bottom:
    move.w d0,(a1)
    dbra d7,detail_bottom
    cmpi.w #2,d1
    bcs backdrop_inter
    moveq #0,d0

backdrop_inter:
    moveq #17,d7

backdrop_center:
    move.w d0,(a1)
    dbra d7,backdrop_center
    move.w #COUNT_BACKDROP-27,d7
    tst.w d1
    beq backdrop_flight
    moveq #0,d0

backdrop_flight:
    move.w d0,(a1)
    dbra d7,backdrop_flight

end_flights:
    bsr reflections_stacks
    bsr reflections_next
    move.w #32,INC
    rts

flight:
    cmpi.w #22,VIEW(a5)
    beq end_cubes
    cmpi.w #3,VIEW(a5)
    beq end_cubes
    cmpi.w #18,VIEW(a5)
    beq end_cubes
    cmpi.w #50,PH(a5)
    beq fall
    cmpi.w #40,PH(a5)
    bne sort_cubes_local

fall:
    moveq #39,d3
    sub.w WAIT(a5),d3
    bcs sort_cubes_local
    move.w COUNT(a5),d7
    beq sort_cubes_local
    cmpi.w #4,d7
    bls count_cubes
    moveq #4,d7

count_cubes:
    move.w d7,d0
    mulu #10,d0
    tst.w (a2)
    bne range_flight
    clr.w 168(a4)
    cmpi.w #16,VIEW(a5)
    bne range_flight
    cmpi.w #9,ACTIVE(a5)
    beq range_flight
    move.w FLASH(a5),d1
    add.w WAIT(a5),d1
    cmpi.w #301,d1
    bcc flight_on_fade
    move.w #52,168(a4)
    bra range_flight

flight_on_fade:
    cmpi.w #30,d0
    bhi range_flight
    move.w #80,168(a4)

range_flight:
    move.l a6,-(a7)
    lea SHADES_SHARDS,a6
    cmpi.w #PROJ2,d5
    bne flight_tint
    adda.w #86,a6

flight_tint:
    tst.w BIAS_MIDDLE
    beq flight_mixed_ready
    adda.w #172,a6

flight_mixed_ready:
    add.w 168(a4),d5
    move.w d0,(a2)
    lea DIST1,a2
    move.w USED(a5),24(a2)
    subq.w #1,d7
    move.w d3,d4
    mulu #82,d4
    clr.w 30(a2)
    tst.w 168(a4)
    beq sort_flight
    cmp.w RESUME_CUBES(a5),d7
    bcc sort_flight
    move.w #1,30(a2)
    moveq #10,d0

sort_flight:
    add.w d0,d5
    subq.w #1,d5
    moveq #0,d6
    tst.w LIGHT
    beq flight_without_reflection
    moveq #-1,d6

flight_without_reflection:
    move.w d5,d6
    lsl.w #6,d6
    addi.w #$8400,d5

flight_line:
    moveq #0,d0
    move.w (a4)+,d0
    add.w d4,d0
    move.l a3,d1
    add.l d0,d1
    move.l d1,a0
    moveq #0,d2
    move.w (a0)+,d2
    bclr #31,d7
    tst.w 30(a2)
    bne layer_unique
    tst.w d7
    beq layer_unique
    move.w -2(a4),d0
    addi.w #3280,d0
    cmp.w 40(a4),d0
    bne layer_unique
    bset #31,d7
    moveq #0,d1
    move.w 3278(a0),d1
    move.l d1,a5

layer_unique:
    move.l a3,-(a7)
    move.l a5,-(a7)
    lea PROFILE_RADIUS,a3
    moveq #9,d4

flight_column:
    move.w (a0)+,d1
    tst.l d7
    bpl cube_whole
    move.w 2(a0),d1
    andi.w #7,d1
    beq face_simple
    move.w 44(a4),d0
    mulu d3,d0
    move.l (a7),d1
    add.l d1,d0
    swap d0
    move.w 2(a0),d1
    andi.w #7,d1
    mulu d1,d0
    move.w (a0),d1
    add.w d0,d1
    bra cube_whole

face_simple:
    move.w (a0),d1

cube_whole:
    addq.w #2,a0
    move.w d5,-2(a1)
    move.w (a0)+,(a1)
    subi.w #$200,d5
    move.w d5,-2(a1)
    move.w (a0)+,(a1)
    addi.w #511,d5
    move.w 2(a4),d0
    mulu d3,d0
    add.l d2,d0
    swap d0
    add.w d1,d0
    move.w d6,-2(a1)
    move.w d0,(a1)
    move.w (a4)+,d1
    tst.l d6
    bpl attribute_cube
    cmpi.w #TINT_CUBES*256+16,d1
    bls light_cube
    tst.w 24(a2)
    beq attribute_cube

light_cube:
    swap d4
    move.w -4(a0),d0
    lsr.w #6,d0
    move.w -2(a0),d1
    lsr.w #6,d1
    move.l (a2)+,a5
    move.w (a5,d0.w),d4
    move.l (a2)+,a5
    add.w (a5,d1.w),d4
    move.l (a2)+,a5
    move.w (a5,d0.w),d0
    move.l (a2)+,a5
    add.w (a5,d1.w),d0
    move.w (a3,d4.w),d4
    move.w (a3,d0.w),d1
    move.l (a2)+,a5
    moveq #0,d0
    move.b (a5,d4.w),d0
    move.l (a2),a5
    add.b (a5,d1.w),d0
    lea -20(a2),a2
    swap d4
    move.w -2(a4),d1
    cmpi.w #TINT_CUBES*256+16,d1
    bhi cube_mark
    add.w d0,d0
    move.w (a6,d0.w),d1
    bra attribute_cube

cube_mark:
    tst.w d0
    beq attribute_cube
    cmpi.w #21,d0
    bls reach_red
    moveq #21,d0

reach_red:
    move.l a5,-(a7)
    move.l INK_CUBE,a5
    btst #4,d1
    beq mark_source
    move.l INK_RIGHT,a5

mark_source:
    lsl.w #5,d0
    adda.w d0,a5
    move.w d1,d0
    lsr.w #8,d0
    subi.w #TINT_CUBES+1,d0
    mulu #704,d0
    adda.w d0,a5
    move.l a0,-(a7)
    lea $400000+201*32,a0
    btst #4,d1
    bne mark_right
    move.w #201*256,d1
    bra palette_mark

mark_right:
    adda.w #32,a0
    move.w #202*256+16,d1

palette_mark:
    move.l (a5)+,(a0)+
    move.l (a5)+,(a0)+
    move.l (a5)+,(a0)+
    move.l (a5)+,(a0)+
    move.l (a7)+,a0
    move.l (a7)+,a5

attribute_cube:
    move.w d1,(a1)
    addq.w #2,a4
    subi.w #64,d6
    dbra d4,flight_column
    addq.l #4,a7
    move.l (a7)+,a3
    tst.w 30(a2)
    beq angle_next
    addi.w #20,d5
    addi.w #1280,d6

angle_next:
    move.w d3,d4
    mulu #82,d4
    dbra d7,flight_line
    move.l (a7)+,a6
    rts

sort_cubes_local:
    move.w (a2),d7
    beq do_return
    add.w 168(a4),d5
    subq.w #1,d7
    addi.w #$8200,d5
    move.w d5,ADDR

mask_cubes:
    move.w #0,(a1)
    dbra d7,mask_cubes

end_cubes:
    clr.w (a2)
    rts

gray_previous:
    lea SHARDS1,a2
    cmpi.l #J1,FOE(a5)
    bne lines_earlier
    lea SHARDS2,a2

lines_earlier:
    move.w COUNT(a5),d3
    subq.w #1,d3

gray_one_rank:
    addq.w #2,a2
    moveq #9,d4

ash_before:
    move.b #TINT_CUBES,(a2)
    addq.w #4,a2
    dbra d4,ash_before
    dbra d3,gray_one_rank
    rts
