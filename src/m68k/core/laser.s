; Per-player field rendering and laser animation.

ORIGIN_TESTCARD = $106040
OPTICAL1 = $106000
OPTICAL2 = $106020
IMPACTS1 = $106100
IMPACTS2 = $106180
PALETTE_G = 180
PALETTE_D = 206

impacts_target:
    lea IMPACTS1,a1
    move.l a4,d0
    cmpi.l #J2,d0
    bne do_return
    lea IMPACTS2,a1
    rts

remember_impact:
    bsr impacts_target
    move.w #155,d0
    sub.w d6,d0
    lsl.w #2,d0
    adda.w d0,a1

color_fragment:
    move.w (a0),d1
    andi.w #15,d1
    subq.w #1,d1
    cmpi.w #7,d1
    bls color_impact
    moveq #0,d1

color_impact:
    addi.w #TINT_CUBES,d1
    lsl.w #8,d1
    move.l a4,d0
    cmpi.l #J2,d0
    bne impact_left
    ori.w #16,d1

impact_left:
    move.w d1,(a1)+
    move.l RNGFX,d0
    bsr generate
    move.l d0,RNGFX
    swap d0
    andi.l #32767,d0
    divu #4608,d0
    swap d0
    move.w d0,(a1)
    rts

frames_versus:
    cmpi.b #2,PLAYERS
    bne do_return
    tst.l ELAPSED
    bne phase_ok
    move.w RNGFX+2,ORIGIN_TESTCARD

phase_ok:
    move.w #1,INC
    move.l a6,a5
    lea OPTICAL1,a4
    lea $400000+PALETTE_G*32,a3
    move.w #PROJ1,d5
    move.w #PALETTE_G*256+48,d6
    moveq #0,d7
    move.w 1024+ACTIVE(a6),d2
    bsr edge_well
    lea BROKEN1,a1
    lea CUBES_LEFT,a2
    move.w #PROJ1+52,d5
    bsr flight_piece
    lea 1024(a6),a5
    lea OPTICAL2,a4
    lea $400000+PALETTE_D*32,a3
    move.w #PROJ2,d5
    move.w #PALETTE_D*256+48,d6
    moveq #1,d7
    move.w ACTIVE(a6),d2
    bsr edge_well
    lea BROKEN2,a1
    lea CUBES_RIGHT,a2
    move.w #PROJ2+52,d5
    bsr flight_piece
    move.w #32,INC
    rts

edge_well:
    move.w VIEW(a5),d1
    cmpi.w #15,d1
    bne others_frames
    tst.w FLASH(a5)
    bne do_return
    moveq #0,d1
    bra frame_ordinary

others_frames:
    cmpi.w #22,d1
    beq edge_projected
    cmpi.w #3,d1
    beq edge_projected
    cmpi.w #18,d1
    beq edge_projected
    tst.w REFLECTION
    bne pause_frame
    jsr verdict_bevel
    bne pause_frame
    cmpi.w #6,d1
    beq do_return
    cmpi.w #4,d1
    beq edge_field
    cmpi.w #5,d1
    beq edge_silver
    tst.w END_NEGA(a5)
    bne fade_nega
    cmpi.w #5,(a4)
    bne frame_ordinary
    move.w d2,-(a7)
    bsr pause_frame
    move.w (a7)+,d2
    move.w VIEW(a5),d1

frame_ordinary:
    moveq #1,d0
    tst.w d1
    bne pick_frame
    cmpi.w #15,d2
    beq pick_frame
    move.w ACTIVE(a5),d1
    moveq #3,d0
    cmpi.w #15,d1
    beq pick_frame
    cmpi.w #17,d1
    beq pick_frame
    moveq #2,d0
    cmpi.w #4,d1
    bcs exit_frame
    cmpi.w #8,d1
    bhi exit_frame

pick_frame:
    cmp.w (a4),d0
    bne new_frame
    tst.w 2(a4)
    beq optical_shot

new_frame:
    clr.w 2(a4)
    bra load_frame

exit_frame:
    move.w (a4),d0
    beq do_return
    cmpi.w #4,d0
    bne fade_frame
    moveq #1,d0

fade_frame:
    addq.w #1,2(a4)
    cmpi.w #6,2(a4)
    bhi pause_frame

load_frame:
    move.w (a4),d1
    move.w d0,(a4)
    subq.w #1,d0
    mulu #7,d0
    add.w 2(a4),d0
    mulu #64,d0
    lea TONES_FRAME,a0
    tst.w d7
    beq tones_left
    adda.w #1344,a0

tones_left:
    adda.w d0,a0
    move.l a3,a1
    bsr copy_32
    tst.w d1
    beq place_frame
    cmpi.w #4,d1
    bne optical_shot

place_frame:
    clr.w 4(a4)
    clr.w 8(a4)
    cmpi.w #2,VIEW(a5)
    beq shared_bevel
    cmpi.w #16,VIEW(a5)
    bne frame_in_place

shared_bevel:
    cmpi.w #9,ACTIVE(a5)
    bne frame_in_place
    move.w #32,8(a4)
    subi.w #32,d5

frame_in_place:
    lea BEVELS,a0
    move.w #11*128,d0
    tst.w d7
    beq marker_frame
    adda.w #264,a0
    move.w #215*128,d0

marker_frame:
    move.w d5,d3
    addi.w #$8400+40,d3
    move.w d3,ADDR
    moveq #1,d1

layer_frame:
    move.w d0,d4
    moveq #5,d2

xcoord_frame:
    move.w d4,DATA
    addi.w #2048,d4
    dbra d2,xcoord_frame
    dbra d1,layer_frame
    subi.w #$200,d3
    move.w d3,ADDR
    moveq #11,d1

ycoord_frame:
    move.w #(496-25)*128+11,DATA
    dbra d1,ycoord_frame
    move.w d5,d3
    addi.w #40,d3
    lsl.w #6,d3
    move.w d6,d4
    moveq #1,d0

plan_frame:
    moveq #5,d1

column_frame:
    bsr strip_eleven
    dbra d1,column_frame
    addi.w #256,d4
    dbra d0,plan_frame
    bra optical_shot

strip_eleven:
    move.w d3,ADDR
    lea DATA,a1
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    move.w (a0)+,(a1)
    move.w d4,(a1)
    addi.w #64,d3
    rts

copy_32:
    moveq #15,d2

word_optical:
    move.l (a0)+,(a1)+
    dbra d2,word_optical
    rts

edge_projected:
    cmpi.w #4,(a4)
    beq do_return
    move.w #4,(a4)
    clr.l 2(a4)
    clr.w 8(a4)
    bra render_impacts

render_optical:
    lea MOVING_PAL+(PALETTE_G-157)*32,a0
    tst.w d7
    beq render_left
    lea MOVING_PAL+(PALETTE_D-157)*32,a0

render_left:
    move.l a3,a1
    bsr copy_32
    bsr copy_32

render_impacts:
    tst.w d7
    bne render_right
    lea MOVING_PAL+(185-157)*32,a0
    lea $400000+185*32,a1
    bra render_faces

render_right:
    lea MOVING_PAL+(210-157)*32,a0
    lea $400000+210*32,a1

render_faces:
    moveq #63,d2
    bra word_optical

pause_frame:
    tst.w (a4)
    beq do_return
    clr.l (a4)
    clr.w 4(a4)
    move.w d5,d3
    addi.w #$8200+40,d3
    moveq #71,d0
    tst.w 8(a4)
    beq range_frame
    sub.w 8(a4),d3
    clr.w 8(a4)
    moveq #39,d0

range_frame:
    move.w d3,ADDR

remove_frame:
    move.w #0,DATA
    dbra d0,remove_frame
    tst.w REFLECTION
    bne do_return
    bra render_optical

optical_shot:
    cmpi.w #1,VIEW(a5)
    beq tint_charge
    cmpi.w #13,VIEW(a5)
    beq tint_charge
    cmpi.w #11,VIEW(a5)
    beq tint_charge
    cmpi.w #14,VIEW(a5)
    bne tint_other

tint_charge:
    tst.w FLASH(a5)
    bne do_return
    bra tones_nega

tint_other:
    cmpi.w #15,VIEW(a5)
    beq tones_nega
    cmpi.w #2,VIEW(a5)
    beq tones_nega
    cmpi.w #16,VIEW(a5)
    beq tones_xray
    cmpi.w #17,VIEW(a5)
    beq tones_nega
    cmpi.w #17,ACTIVE(a5)
    beq tones_nega
    cmpi.w #10,VIEW(a5)
    beq lead_fixed
    cmpi.w #20,VIEW(a5)
    bcc lead_moving
    cmpi.w #12,VIEW(a5)
    bne remove_shot
    move.w FLASH(a5),d1
    cmpi.w #21,d1
    bcs remove_shot
    cmpi.w #200,d1
    bcc remove_shot
    cmpi.w #135,d1
    beq remove_shot
    move.w CONSTR(a5),d4
    lsr.w #1,d4
    subq.w #1,d4
    cmpi.w #9,d4
    bhi remove_shot
    tst.w d7
    beq number_shot
    addi.w #10,d4

number_shot:
    move.w d4,d0
    lsl.w #2,d0
    lea POSITION_SHOT,a2
    adda.w d0,a2
    move.w d5,d3
    addi.w #72,d3
    cmpi.w #136,d1
    bcc shot_vertical
    lea GREEN,a0
    move.l (a0)+,66(a3)
    move.w ORIGIN_TESTCARD,d2
    add.w ELAPSED+2,d2
    btst #0,d2
    beq mark_yellow
    addq.w #2,a0

mark_yellow:
    move.w (a0),70(a3)
    subi.w #21,d1
    lsr.w #2,d1
    cmpi.w #21,d1
    bls aim_stage
    moveq #21,d1

aim_stage:
    mulu #22,d4
    add.w d1,d4
    addq.w #1,d4
    cmp.w 4(a4),d4
    beq do_return
    move.w d4,4(a4)
    subq.w #1,d4
    mulu #14,d4
    lea STATES_CROSSHAIR,a1
    adda.w d4,a1
    move.w d3,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a2),d2
    moveq #6,d1

aim_x:
    move.w d2,DATA
    addi.w #2048,d2
    dbra d1,aim_x
    subi.w #$200,d0
    move.w d0,ADDR
    moveq #6,d1

aim_y:
    move.w #496*128+6,DATA
    dbra d1,aim_y
    lsl.w #6,d3
    move.w d6,d4
    addi.w #512,d4
    moveq #6,d1

aim_scb:
    lea STROKES_CROSSHAIR,a0
    adda.w (a1)+,a0
    move.w d3,ADDR
    moveq #5,d2

aim_word:
    move.w (a0)+,DATA
    move.w d4,DATA
    dbra d2,aim_word
    addi.w #64,d3
    dbra d1,aim_scb
    rts

remove_shot:
    tst.w 4(a4)
    beq do_return
    clr.w 4(a4)
    move.w d5,d0
    addi.w #$8200+52,d0
    move.w d0,ADDR
    moveq #46,d0

remove_shot_scb:
    move.w #0,DATA
    dbra d0,remove_shot_scb
    rts

shot_vertical:
    move.w d4,6(a4)
    move.w #-1,4(a4)
    move.w d3,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w 2(a2),d2
    move.w d2,DATA
    addi.w #1024,d2
    move.w d2,DATA
    subi.w #$200,d0
    move.w d0,ADDR
    move.w #(496-31)*128+11,DATA
    move.w #(496-31)*128+11,DATA
    lsl.w #6,d3
    mulu #390,d4
    subi.w #136,d1
    mulu #6,d1
    add.w d1,d4
    lea STATES_SHOT,a2
    adda.w d4,a2
    lea PROFILES_SHOT,a0
    adda.w (a2)+,a0
    lea 64(a3),a1
    bsr copy_32
    move.w d6,d4
    addi.w #512,d4
    lea STROKES_SHOT,a0
    adda.w (a2)+,a0
    bsr strip_eleven
    addi.w #256,d4
    lea STROKES_SHOT,a0
    adda.w (a2)+,a0
    bsr strip_eleven
    lea TONES_IMPACTS,a0
    move.w FLASH(a5),d1
    subi.w #169,d1
    bls refresh_faces
    cmpi.w #28,d1
    bhi faces_ready
    lsr.w #2,d1
    lsl.w #8,d1
    adda.w d1,a0

refresh_faces:
    lea $400000+185*32,a1
    tst.w d7
    beq write_faces
    lea $400000+210*32,a1

write_faces:
    moveq #63,d2
    bsr word_optical

faces_ready:
    lea IMPACTS_TILES,a3
    move.w 6(a4),d0
    mulu #40*AGES_BRIGHT,d0
    adda.w d0,a3
    move.w #(TINT_CUBES-185)*256-48,d6
    lea IMPACTS1,a1
    lea CUBES_LEFT,a2
    moveq #20,d4
    sub.w CONSTR(a5),d4
    tst.w d7
    beq base_impact
    move.w #(TINT_CUBES-210)*256-32,d6
    lea IMPACTS2,a1
    lea CUBES_RIGHT,a2
    move.w CONSTR(a5),d4
    subq.w #2,d4

base_impact:
    lsl.w #2,d4
    addq.w #2,d4
    move.w FLASH(a5),d3
    subi.w #156,d3
    addi.w #52+19,d5
    moveq #19,d7

line_impact:
    tst.w (a1)
    beq after_impact
    cmpi.w #40,d3
    bcc impact_invisible
    move.w d3,d0
    mulu #82,d0
    move.l a2,a0
    adda.w d0,a0
    moveq #0,d2
    move.w (a0),d2
    adda.w d4,a0
    move.w 2(a1),d0
    mulu d3,d0
    add.l d2,d0
    swap d0
    move.w (a1),d2
    cmpi.w #AGES_BRIGHT,d3
    bcc quit_light
    move.w d3,d1
    add.w d1,d1
    move.w (a3,d1.w),d1
    beq quit_light
    add.w d1,d0
    sub.w d6,d2
    move.w d5,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    move.w #0,DATA
    addi.w #27,d5
    bsr display_face
    subi.w #27,d5
    bra after_impact

quit_light:
    move.w d5,d1
    addi.w #$8200+27,d1
    move.w d1,ADDR
    move.w #0,DATA
    add.w (a0),d0
    bsr display_face
    bra after_impact

display_face:
    move.w d5,d1
    lsl.w #6,d1
    move.w d1,ADDR
    move.w d0,DATA
    move.w d2,DATA
    move.w d5,d1
    addi.w #$8400,d1
    move.w d1,ADDR
    move.w 4(a0),DATA
    subi.w #$200,d1
    move.w d1,ADDR
    move.w 6(a0),DATA
    rts

impact_invisible:
    cmpi.w #40,d3
    bne after_impact
    move.w d5,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    move.w #0,DATA

after_impact:
    adda.w #AGES_BRIGHT*2,a3
    adda.w #3280,a2
    addq.w #4,a1
    subq.w #1,d5
    addq.w #1,d3
    dbra d7,line_impact
    rts
BROKEN1 = $106200
BROKEN2 = $106300

scatter_piece:
    bsr position
    bsr address
    move.l a0,d4
    sub.l a5,d4
    subi.w #ROW,d4
    lea BROKEN1,a2
    move.l a5,d0
    cmpi.l #J2,d0
    bne broken_address
    lea BROKEN2,a2

broken_address:
    clr.w (a2)
    clr.w 40(a2)
    move.w VIEW(a5),2(a2)
    lea 4(a2),a3
    move.l RNGFX,d0

broken_next:
    bsr generate
    move.w (a1)+,d1
    add.w d4,d1
    move.w d1,d2
    lsr.w #5,d2
    subq.w #1,d2
    cmpi.w #19,d2
    bhi broken_outside_screen
    andi.w #31,d1
    subq.w #2,d1
    cmpi.w #18,d1
    bhi broken_outside_screen
    addq.w #1,(a2)
    cmpi.w #2,VIEW(a5)
    beq broken_lead
    cmpi.w #17,VIEW(a5)
    beq broken_lead
    cmpi.w #10,VIEW(a5)
    beq broken_lead
    cmpi.w #14,VIEW(a5)
    beq broken_lead
    cmpi.w #1,VIEW(a5)
    beq broken_lead
    cmpi.w #13,VIEW(a5)
    beq broken_lead
    cmpi.w #11,VIEW(a5)
    beq broken_lead
    mulu #3280,d2
    move.w d2,(a3)+
    move.w PI(a5),d3
    addi.w #TINT_CUBES-1,d3
    lsl.w #8,d3
    move.l a5,d2
    cmpi.l #J2,d2
    beq broken_right
    neg.w d1
    addi.w #18,d1
    bra broken_column

broken_right:
    ori.w #16,d3

broken_column:
    lsl.w #2,d1
    bra note_column

broken_lead:
    mulu #RANK_LEAD,d2
    move.w d2,(a3)+
    move.w PI(a5),d3
    addi.w #TINT_CUBES-1,d3
    lsl.w #8,d3
    mulu #3,d1

note_column:
    addq.w #2,d1
    move.w d1,(a3)+
    move.w d3,(a3)+
    move.l d0,d1
    swap d1
    andi.l #32767,d1
    divu #4608,d1
    swap d1
    move.w d1,(a3)+

broken_outside_screen:
    dbra d5,broken_next
    move.l d0,RNGFX
    rts

flight_piece:
    move.w (a1),d7
    beq do_return
    subq.w #1,d7
    cmpi.w #3,VIEW(a5)
    beq end_broken
    cmpi.w #18,VIEW(a5)
    beq end_broken
    tst.b FINISH
    bne mask_piece
    move.w VIEW(a5),d0
    cmp.w 2(a1),d0
    bne mask_piece
    move.w FLASH(a5),d3
    subq.w #2,d3
    bcs do_return
    cmpi.w #2,d0
    beq flight_lead_initial
    cmpi.w #17,d0
    beq flight_lead_initial
    cmpi.w #10,d0
    beq flight_lead_initial
    cmpi.w #13,d0
    beq flight_lead_initial
    cmpi.w #14,d0
    beq flight_lead_initial
    cmpi.w #1,d0
    beq flight_lead_initial
    cmpi.w #11,d0
    beq flight_lead_initial
    cmpi.w #40,d3
    bcc mask_piece
    move.w d3,d4
    mulu #82,d4
    addq.w #4,a1

fragment_piece:
    moveq #0,d0
    move.w (a1)+,d0
    add.w d4,d0
    move.l a2,d1
    add.l d0,d1
    move.l d1,a0
    moveq #0,d2
    move.w (a0),d2
    adda.w (a1)+,a0
    move.w 2(a1),d0
    mulu d3,d0
    add.l d2,d0
    swap d0
    add.w (a0),d0
    move.w (a1),d2
    bsr display_face
    addq.w #4,a1
    addq.w #1,d5
    dbra d7,fragment_piece
    rts

mask_piece:
    cmpi.w #13,2(a1)
    bne check_double
    tst.w 40(a1)
    beq mask_charge
    move.w #367,d5
    moveq #7,d7
    bra mask_normal

check_double:
    cmpi.w #1,2(a1)
    bne mask_normal

mask_charge:
    addi.w #56,d5

mask_normal:
    addi.w #$8200,d5
    move.w d5,ADDR

mask_fragment:
    move.w #0,DATA
    dbra d7,mask_fragment

end_broken:
    clr.w (a1)
    rts
