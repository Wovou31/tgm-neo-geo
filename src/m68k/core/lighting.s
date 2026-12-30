; Build the color and intensity changes for item halos.

point_gauge_1:
    move.l (a2)+,a5
    move.w 218(a5),d4
    move.l (a2)+,a5
    add.w (a5,d1.w),d4
    move.l (a2)+,a5
    move.w 218(a5),d0
    move.l (a2)+,a5
    add.w (a5,d1.w),d0
    lea PROFILE_RADIUS,a5
    move.w (a5,d4.w),d4
    move.w (a5,d0.w),d2
    move.l (a2)+,a5
    moveq #0,d0
    move.b (a5,d4.w),d0
    move.l (a2),a5
    add.b (a5,d2.w),d0
    rts

point_gauge_2:
    move.l (a2)+,a5
    move.w 398(a5),d4
    move.l (a2)+,a5
    add.w (a5,d1.w),d4
    move.l (a2)+,a5
    move.w 398(a5),d0
    move.l (a2)+,a5
    add.w (a5,d1.w),d0
    lea PROFILE_RADIUS,a5
    move.w (a5,d4.w),d4
    move.w (a5,d0.w),d2
    move.l (a2)+,a5
    moveq #0,d0
    move.b (a5,d4.w),d0
    move.l (a2),a5
    add.b (a5,d2.w),d0
    rts
DIST1 = $105300
DIST2 = DIST1+8
TONE_RADIUS1 = DIST1+16
TONE_RADIUS2 = DIST1+20
STACK1 = $105400
STACK2 = $105a00
OFFSET1 = $10531a
OFFSET2 = $10531c
CARD1 = $105320
CARD2 = $105324
REFLECTION = $105328
CLOCK = $10532a
PASSAGE = $10532c
AXIS_WAVE = $10532e
INK_CUBE = $105330
INK_TIME = $105334
BIAS_WAVE = $105338
BIAS_MIDDLE = $10533a
AXIS_RIGHT = $10533c
INK_RIGHT = $105380

initialize_radius:
    clr.l ORIGIN1
    clr.w LIGHT
    clr.l BIAS_WAVE
    clr.w REFLECTION
    clr.w CLOCK
    clr.l OFFSET1
    clr.w STACK1
    clr.w STACK2
    move.l #STACK1,STACK1-4
    move.l #STACK2,STACK2-4
    lea TONES,a0
    move.w #139,d7

restore_tones:
    clr.l (a0)+
    dbra d7,restore_tones
    move.l #EMPTY_WAVE,DIST1
    move.l #EMPTY_WAVE,DIST1+4
    move.l #EMPTY_WAVE,DIST2
    move.l #EMPTY_WAVE,DIST2+4
    rts

center_radius:
    moveq #19,d1
    sub.w d7,d1
    move.w d1,d3
    mulu #1024,d3
    addi.l #SQUARE_Y,d3
    mulu #96,d1
    tst.w d4
    bpl center_right
    move.l d3,DIST1+4
    move.w d6,d2
    mulu #1024,d2
    addi.l #SQUARE_X,d2
    move.l d2,DIST1
    moveq #9,d2
    sub.w d6,d2
    move.w d2,d3
    andi.w #1,d3
    mulu #48,d3
    andi.w #$fffe,d2
    add.w d3,d2
    add.w d1,d2
    move.w d2,ORIGIN1
    moveq #34,d2
    sub.w d6,d2
    mulu #39,d2
    add.w d7,d2
    move.w d2,OFFSET1
    rts

center_right:
    move.l d3,DIST2+4
    moveq #19,d2
    sub.w d6,d2
    mulu #1024,d2
    addi.l #SQUARE_X,d2
    move.l d2,DIST2
    move.w d6,d2
    move.w d2,d3
    andi.w #1,d3
    mulu #48,d3
    andi.w #$fffe,d2
    add.w d3,d2
    add.w d1,d2
    move.w d2,ORIGIN2
    move.w d6,d2
    mulu #39,d2
    add.w d7,d2
    move.w d2,OFFSET2
    rts

glow_item:
    cmpi.b #2,PLAYERS
    bne do_return
    moveq #0,d6
    lea EMPTY_WAVE,a2
    lea EMPTY_WAVE,a3
    move.l #EMPTY_WAVE,TONE_RADIUS1
    move.l #EMPTY_WAVE,TONE_RADIUS2
    move.l #EMPTY_WAVE,CARD1
    move.l #EMPTY_WAVE,CARD2
    cmpi.b #2,CFG_HALO
    beq end_rays
    tst.b FINISH
    bne end_rays
    tst.l $100150
    bne end_rays
    cmpi.w #40,PH(a6)
    bne radius_right
    tst.w USED(a6)
    beq radius_right
    moveq #39,d0
    sub.w WAIT(a6),d0
    bls radius_right
    cmpi.w #23,d0
    bhi radius_right
    subq.w #1,d0
    jsr op_item_glow
    move.w d0,d1
    mulu #STRIDE_RADIUS,d1
    addi.l #RAYS,d1
    move.l d1,TONE_RADIUS1
    move.w d0,d1
    mulu #STRIDE_STACK,d1
    addi.l #WAVE_STACK,d1
    move.l d1,a0
    adda.w OFFSET1,a0
    move.l a0,CARD1
    mulu #SPAN,d0
    addi.l #WAVE1,d0
    move.l d0,a2
    adda.w ORIGIN1,a2
    moveq #1,d6

radius_right:
    cmpi.w #40,1024+PH(a6)
    bne end_rays
    tst.w 1024+USED(a6)
    beq end_rays
    moveq #39,d0
    sub.w 1024+WAIT(a6),d0
    bls end_rays
    cmpi.w #23,d0
    bhi end_rays
    subq.w #1,d0
    jsr op_item_glow
    move.w d0,d1
    mulu #STRIDE_RADIUS,d1
    addi.l #RAYS,d1
    move.l d1,TONE_RADIUS2
    move.w d0,d1
    mulu #STRIDE_STACK,d1
    addi.l #WAVE_STACK,d1
    move.l d1,a0
    adda.w OFFSET2,a0
    move.l a0,CARD2
    mulu #SPAN,d0
    addi.l #WAVE2,d0
    move.l d0,a3
    adda.w ORIGIN2,a3
    addq.w #2,d6

end_rays:
    move.w LIGHT,d3
    move.w d6,LIGHT
    cmp.w d6,d3
    bne switch_glow
    tst.w d6
    bne check_glow
    tst.w REFLECTION
    bne restore_moving
    bra check_glow

switch_glow:
    lea LINKS,a0
    moveq #COUNT_LINKS-1,d7
    moveq #-1,d1

links_update:
    lea TONES,a1
    adda.w (a0)+,a1
    move.l d1,(a1)
    dbra d7,links_update
    move.w #1,INC
    move.w #$8200+FRAME1,ADDR
    moveq #COUNT_GAUGES-1,d7
    tst.w d6
    beq restore_gauges

mask_frames:
    move.w #0,DATA
    dbra d7,mask_frames
    lea FAMILIES,a0
    move.w USED(a6),d0
    add.w d0,d0
    move.w (a0,d0.w),d0
    move.w 1024+USED(a6),d1
    add.w d1,d1
    move.w (a0,d1.w),d1
    cmpi.w #3,d6
    beq two_families
    cmpi.w #1,d6
    beq family_left
    move.w d1,d0

family_left:
    move.w d0,d1

two_families:
    move.w d0,AXIS_WAVE
    move.w d1,AXIS_RIGHT
    sub.w d0,d1
    muls #STRIDE_TINT_WAVE,d1
    move.w d1,BIAS_MIDDLE
    move.w d0,d1
    mulu #STRIDE_TINT_WAVE,d1
    move.w d1,BIAS_WAVE
    mulu #12,d0
    lea SOURCES_WAVE,a1
    adda.w d0,a1
    move.l (a1)+,a0
    move.l (a1)+,INK_CUBE
    move.l (a1),INK_TIME
    move.l INK_CUBE,INK_RIGHT
    tst.w BIAS_MIDDLE
    bne colors_mixed
    move.w #503,d7
    bra copy_gray

colors_mixed:
    move.w AXIS_RIGHT,d0
    mulu #12,d0
    lea SOURCES_WAVE,a1
    adda.w d0,a1
    move.l (a1)+,a5
    move.l (a1),INK_RIGHT
    move.l a5,-(a7)
    lea $400000+ASH*32,a1
    lea $400000+203*32,a5
    bsr half_tints
    move.l (a7)+,a0
    bsr half_tints
    bra check_glow

half_tints:
    moveq #9,d7

tints_cubes:
    adda.w #32,a0
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    adda.w #16,a0
    adda.w #16,a1
    dbra d7,tints_cubes
    adda.w #32*3+256,a0
    moveq #1,d2

tints_blocks:
    moveq #63,d7

tints_group:
    move.l (a0)+,(a5)+
    dbra d7,tints_group
    adda.w #256,a0
    dbra d2,tints_blocks
    rts

restore_gauges:
    clr.w BIAS_MIDDLE
    lea FRAMES+COUNT_GAUGES*2,a0

restore_frames:
    move.w (a0)+,DATA
    dbra d7,restore_frames
    tst.l $100150
    beq check_glow

restore_moving:
    lea MOVING_PAL+(ASH-157)*32,a0
    move.w #503,d7

copy_gray:
    lea $400000+ASH*32,a1

gray_next:
    move.l (a0)+,(a1)+
    dbra d7,gray_next

check_glow:
    or.w d6,d3
    move.w d3,REFLECTION
    beq do_return
    move.w #-1,PASSAGE
    tst.b FINISH
    bne begin_glow
    move.w #2,PASSAGE
    cmpi.w #40,PH(a6)
    bne test_top_right
    cmpi.w #3280*5,SHARDS1
    bcc advance_flight

test_top_right:
    cmpi.w #40,1024+PH(a6)
    bne begin_glow
    cmpi.w #3280*5,SHARDS2
    bcs begin_glow

advance_flight:
    move.w #5,PASSAGE

begin_glow:
    lea TONES,a4
    lea LIGHTS,a0
    lea GLOW,a5
    adda.w BIAS_WAVE,a5
    move.w #1,INC
    move.l a6,-(a7)
    lea DATA,a6
    moveq #6,d7
    cmpi.w #3,d6
    beq light_y
    cmpi.w #2,d6
    bne wave_unique
    move.l a3,a2

wave_unique:
    lea CODE_WAVE,a3

line_unique:
    moveq #19,d6

zone_unique:
    move.w (a2)+,d0
    move.l (a3,d0.w),d0

sample_single:
    cmp.l (a4),d0
    beq same_tone_single
    move.w (a4),d5
    move.l d0,(a4)
    bne zone_bright_single
    tst.w LIGHT
    beq restore_single

zone_bright_single:
    lea $400000,a1
    adda.w 14(a0),a1
    tst.w (a4)
    bne front_wave_single
    tst.w d5
    beq copy_full_single
    move.w (a0),-2(a6)
    move.w 8(a0),d2
    move.w 2(a0),(a6)
    move.w d2,(a6)
    move.w 6(a0),(a6)
    move.w d2,(a6)

copy_full_single:
    andi.w #255,d0
    cmpi.w #11,d0
    bls full_ok_single
    moveq #11,d0

full_ok_single:
    lsl.w #5,d0
    move.l a5,d5
    adda.w d0,a5
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l d5,a5
    bra same_tone_single

restore_single:
    move.w (a0),d2
    cmpi.w #8*64,d2
    bcc return_right_single
    tst.w $100150
    bne palette_origin_single
    bra return_background_single

return_right_single:
    tst.w $100152
    bne palette_origin_single

return_background_single:
    move.w d2,ADDR
    move.w 4(a0),d2
    move.w 2(a0),(a6)
    move.w d2,(a6)
    move.w 6(a0),(a6)
    move.w d2,(a6)

palette_origin_single:
    lea $400000,a1
    adda.w 14(a0),a1
    cmpi.w #157*32,14(a0)
    bcs copy_full_single
    move.l a5,-(a7)
    lea MOVING_PAL-5024,a5
    adda.w 14(a0),a5
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a7)+,a5
    bra same_tone_single

front_wave_single:
    cmp.w (a4),d5
    bne new_clip_single
    move.l a5,d5
    bra tones_clips_single

new_clip_single:
    move.l a5,d5
    move.w (a0),-2(a6)
    lea CUTS+32768,a5
    adda.w (a4),a5
    move.w 12(a0),d1
    move.w (a5)+,d2
    add.w 10(a0),d2
    move.w d2,(a6)
    move.w d1,(a6)
    move.w (a5),d2
    add.w 10(a0),d2
    move.w d2,(a6)
    move.w d1,(a6)
    move.l d5,a5

tones_clips_single:
    move.w d0,d1
    andi.w #$ff00,d1
    lsr.w #4,d1
    cmpi.w #21*16,d1
    bls outside_ok_single
    move.w #21*16,d1

outside_ok_single:
    adda.w #BEGIN_EDGE,a5
    adda.w d1,a5
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l d5,a5
    andi.w #255,d0
    cmpi.w #21,d0
    bls inside_ok_single
    moveq #21,d0

inside_ok_single:
    lsl.w #4,d0
    adda.w #BEGIN_EDGE,a5
    adda.w d0,a5
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l d5,a5

same_tone_single:
    addq.w #4,a4
    adda.w #16,a0
    adda.w #STRIDE_LIGHT,a5
    dbra d6,zone_unique
    bra end_row_unique

light_y:
    move.l #CODE_WAVE,d3
    moveq #1,d4

half_light:
    moveq #9,d6

light_x:
    move.l d3,a1
    move.w (a2)+,d0
    move.l (a1,d0.w),d0
    move.w (a3)+,d1
    move.l (a1,d1.w),d1
    bpl sum
    tst.l d0
    bmi crossing

sum:
    add.l d1,d0
    bra sample

crossing:
    move.w d0,d2
    andi.w #$ff00,d2
    bne edge_right
    move.w d1,d2
    andi.w #$ff00,d2
    bne edge_left
    cmp.b d0,d1
    bls edge_left

edge_right:
    move.l d0,d2
    move.l d1,d0
    move.l d2,d1

edge_left:
    move.w d1,d2
    lsr.w #8,d2
    andi.l #255,d1
    add.w d2,d1
    lsr.w #1,d1
    move.w d1,d2
    lsl.w #8,d2
    or.w d2,d1
    add.w d1,d0

sample:
    cmp.l (a4),d0
    beq same_tone
    move.w (a4),d5
    move.l d0,(a4)
    bne zone_bright
    tst.w LIGHT
    beq restore

zone_bright:
    lea $400000,a1
    adda.w 14(a0),a1
    tst.w (a4)
    bne front_wave
    tst.w d5
    beq copy_full
    move.w (a0),-2(a6)
    move.w 8(a0),d2
    move.w 2(a0),(a6)
    move.w d2,(a6)
    move.w 6(a0),(a6)
    move.w d2,(a6)

copy_full:
    andi.w #255,d0
    cmpi.w #11,d0
    bls full_ok
    moveq #11,d0

full_ok:
    lsl.w #5,d0
    move.l a5,d5
    adda.w d0,a5
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l d5,a5
    bra same_tone

restore:
    move.w (a0),d2
    cmpi.w #8*64,d2
    bcc return_right
    tst.w $100150
    bne palette_origin
    bra return_background

return_right:
    tst.w $100152
    bne palette_origin

return_background:
    move.w d2,ADDR
    move.w 4(a0),d2
    move.w 2(a0),(a6)
    move.w d2,(a6)
    move.w 6(a0),(a6)
    move.w d2,(a6)

palette_origin:
    lea $400000,a1
    adda.w 14(a0),a1
    cmpi.w #157*32,14(a0)
    bcs copy_full
    move.l a5,-(a7)
    lea MOVING_PAL-5024,a5
    adda.w 14(a0),a5
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a7)+,a5
    bra same_tone

front_wave:
    cmp.w (a4),d5
    bne new_clip
    move.l a5,d5
    bra tones_clips

new_clip:
    move.l a5,d5
    move.w (a0),-2(a6)
    lea CUTS+32768,a5
    adda.w (a4),a5
    move.w 12(a0),d1
    move.w (a5)+,d2
    add.w 10(a0),d2
    move.w d2,(a6)
    move.w d1,(a6)
    move.w (a5),d2
    add.w 10(a0),d2
    move.w d2,(a6)
    move.w d1,(a6)
    move.l d5,a5

tones_clips:
    move.w d0,d1
    andi.w #$ff00,d1
    lsr.w #4,d1
    cmpi.w #21*16,d1
    bls outside_ok
    move.w #21*16,d1

outside_ok:
    adda.w #BEGIN_EDGE,a5
    adda.w d1,a5
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l d5,a5
    andi.w #255,d0
    cmpi.w #21,d0
    bls inside_ok
    moveq #21,d0

inside_ok:
    lsl.w #4,d0
    adda.w #BEGIN_EDGE,a5
    adda.w d0,a5
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l (a5)+,(a1)+
    move.l d5,a5

same_tone:
    addq.w #4,a4
    adda.w #16,a0
    adda.w #STRIDE_LIGHT,a5
    dbra d6,light_x
    tst.w d4
    beq end_row
    adda.w BIAS_MIDDLE,a5
    moveq #0,d4
    bra half_light

end_row:
    move.w BIAS_MIDDLE,d0
    neg.w d0
    adda.w d0,a5
    adda.w #344,a3

end_row_unique:
    adda.w #344,a2
    cmp.w PASSAGE,d7
    bne continue_light
    move.l (a7),a6
    move.w d7,-(a7)
    move.l a5,-(a7)
    move.l a4,-(a7)
    move.l a3,-(a7)
    move.l a2,-(a7)
    move.l a0,-(a7)
    bsr draw_flights
    move.l (a7)+,a0
    move.l (a7)+,a2
    move.l (a7)+,a3
    move.l (a7)+,a4
    move.l (a7)+,a5
    move.w (a7)+,d7
    lea DATA,a6

continue_light:
    cmpi.w #3,LIGHT
    beq continue_two_waves
    dbra d7,line_unique
    bra continue_reflections

continue_two_waves:
    dbra d7,light_y

continue_reflections:
    move.l (a7)+,a6
    move.w #32,INC
    jmp CODE_GAUGES

reflections_stacks:
    tst.w REFLECTION
    beq do_return
    move.l CARD1,a2
    move.l CARD2,a3
    lea STEPS,a4
    tst.w BIAS_MIDDLE
    beq lighting_stacks
    lea INTENSITIES1,a4

lighting_stacks:
    lea DATA,a1
    moveq #0,d1
    moveq #0,d2
    cmpi.w #40,PH(a6)
    bne reflection_j2
    tst.w VIEW(a6)
    bne reflection_j2
    lea STACK1,a0
    bsr reflection_stack

reflection_j2:
    cmpi.w #40,1024+PH(a6)
    bne do_return
    tst.w 1024+VIEW(a6)
    bne do_return
    lea STACK2,a0
    tst.w BIAS_MIDDLE
    beq reflection_stack
    lea INTENSITIES2,a4

reflection_stack:
    tst.w LIGHT
    beq restore_stack
    move.l a0,a5
    move.l -4(a5),a0
    moveq #53,d7

reflection_partial:
    move.w (a0)+,d3
    beq stack_end
    move.w (a0)+,d0
    move.w (a0)+,d2
    move.b (a2,d0.w),d1
    add.b (a3,d0.w),d1
    beq send_tint
    cmpi.w #14*256,d2
    bne block_colored
    move.w #9*256,d2

block_colored:
    add.w (a4,d1.w),d2

send_tint:
    move.w d3,ADDR
    move.w d2,(a1)
    dbra d7,reflection_partial
    tst.w (a0)
    bne stack_pause

stack_end:
    move.l a5,a0

stack_pause:
    move.l a0,-4(a5)
    rts

restore_stack:
    move.w (a0)+,d3
    beq do_return
    move.w d3,ADDR
    addq.w #2,a0
    move.w (a0)+,(a1)
    bra restore_stack

reflection_timer:
    tst.w REFLECTION
    beq do_return
    move.w #(159-5)*2,d0
    move.w #(509-218)*2,d1
    lea DIST1,a2
    move.l (a2),a5
    move.w (a5,d0.w),d4
    move.l 4(a2),a5
    add.w 582(a5),d4
    move.l 8(a2),a5
    move.w (a5,d0.w),d0
    move.l 12(a2),a5
    add.w (a5,d1.w),d0
    lea PROFILE_RADIUS,a5
    move.w (a5,d4.w),d4
    move.w (a5,d0.w),d2
    move.l 16(a2),a5
    moveq #0,d0
    move.b (a5,d4.w),d0
    move.l 20(a2),a5
    add.b (a5,d2.w),d0
    move.w d0,CLOCK
    move.l INK_TIME,a0
    tst.b TWENTY
    beq choice_clock
    adda.w #832,a0

choice_clock:
    mulu #26,d0
    adda.w d0,a0
    lea $401fe2,a5
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.l (a0)+,(a5)+
    move.w (a0),(a5)
    tst.w CLOCK
    bne do_return
    move.w #(197-5)*2,d0
    lea DIST1,a2
    move.l (a2),a5
    move.w (a5,d0.w),d4
    move.l 4(a2),a5
    add.w 582(a5),d4
    move.l 8(a2),a5
    move.w (a5,d0.w),d0
    move.l 12(a2),a5
    add.w (a5,d1.w),d0
    lea PROFILE_RADIUS,a5
    move.w (a5,d4.w),d4
    move.w (a5,d0.w),d2
    move.l 16(a2),a5
    moveq #0,d0
    move.b (a5,d4.w),d0
    move.l 20(a2),a5
    add.b (a5,d2.w),d0
    move.w d0,CLOCK
    bne do_return
    move.w #(120-5)*2,d0
    lea DIST1,a2
    move.l (a2),a5
    move.w (a5,d0.w),d4
    move.l 4(a2),a5
    add.w 582(a5),d4
    move.l 8(a2),a5
    move.w (a5,d0.w),d0
    move.l 12(a2),a5
    add.w (a5,d1.w),d0
    lea PROFILE_RADIUS,a5
    move.w (a5,d4.w),d4
    move.w (a5,d0.w),d2
    move.l 16(a2),a5
    moveq #0,d0
    move.b (a5,d4.w),d0
    move.l 20(a2),a5
    add.b (a5,d2.w),d0
    move.w d0,CLOCK
    rts

reflection_opponent:
    cmpi.b #2,PLAYERS
    bne do_return
    cmpi.w #40,PH(a5)
    beq do_return
    tst.w VIEW(a5)
    bne do_return
    tst.l $100150
    bne do_return
    move.l a6,a1
    lea CELL_STACK+800,a2
    move.w OFFSET1,d1
    cmpi.w #$7386,d7
    beq reflection_other
    lea 1024(a6),a1
    lea CELL_STACK,a2
    move.w OFFSET2,d1

reflection_other:
    cmpi.w #40,PH(a1)
    bne do_return
    tst.w USED(a1)
    beq do_return
    moveq #38,d0
    sub.w WAIT(a1),d0
    cmpi.w #23,d0
    bcc do_return
    cmpi.w #9,d0
    bcs do_return
    mulu #STRIDE_STACK,d0
    addi.l #WAVE_STACK,d0
    move.l d0,a0
    adda.w d1,a0
    lea STEPS,a1
    adda.w #-798,a4
    move.w #199,d7
    moveq #0,d1

reflection_cell:
    move.w (a2),d0
    move.b (a0,d0.w),d1
    beq cell_next_local
    move.w (a4),d2
    cmpi.w #14*256,d2
    bne check_block
    move.w #9*256,d2
    bra cell_tint

check_block:
    cmpi.w #2*256,d2
    bcs cell_next_local
    cmpi.w #8*256,d2
    bhi cell_next_local

cell_tint:
    add.w (a1,d1.w),d2
    move.w d2,(a4)

cell_next_local:
    addq.w #4,a2
    addq.w #4,a4
    dbra d7,reflection_cell
    rts
REF_NEXT1 = $105340
REF_NEXT2 = $105360

reflections_next:
    tst.w REFLECTION
    beq do_return
    lea REF_NEXT1,a0
    lea PAL_NEXT1,a1
    move.w AXIS_WAVE,d3
    move.w #(56-5)*2,d0
    bsr tint_preview
    lea REF_NEXT2,a0
    lea PAL_NEXT2,a1
    move.w AXIS_RIGHT,d3
    move.w #(260-5)*2,d0

tint_preview:
    move.w #(509-21)*2,d1
    lea DIST1,a2
    move.l (a2),a5
    move.w (a5,d0.w),d4
    move.l 4(a2),a5
    add.w 976(a5),d4
    move.l 8(a2),a5
    move.w (a5,d0.w),d0
    move.l 12(a2),a5
    add.w (a5,d1.w),d0
    lea PROFILE_RADIUS,a5
    move.w (a5,d4.w),d4
    move.w (a5,d0.w),d2
    move.l 16(a2),a5
    moveq #0,d0
    move.b (a5,d4.w),d0
    move.l 20(a2),a5
    add.b (a5,d2.w),d0
    tst.w d3
    beq preview_tone_0
    cmpi.w #1,d3
    beq preview_tone_1

preview_tone_2:
    mulu #64,d0
    lea BLUE_MVS,a3
    adda.w d0,a3
    moveq #8,d7

preview_ink_2:
    move.w (a0)+,d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq preview_pair
    addq.w #2,d1

preview_pair:
    andi.w #$eff0,d0
    or.w (a3,d1.w),d0
    move.w d0,(a1)+
    dbra d7,preview_ink_2
    rts

preview_tone_1:
    mulu #32,d0
    lea GREEN_MVS,a3
    adda.w d0,a3
    moveq #8,d7

preview_ink_1:
    move.w (a0)+,d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a3,d1.w),d0
    move.w d0,(a1)+
    dbra d7,preview_ink_1
    rts

preview_tone_0:
    mulu #160,d0
    lea RED_MVS,a3
    adda.w d0,a3
    moveq #8,d7

preview_ink_0:
    move.w (a0)+,d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a3,d1.w),d0
    move.w d0,(a1)+
    dbra d7,preview_ink_0
    rts
