; Title and demonstration state machine with BIOS-controlled credits.

PALETTE_PLAN = $10018e
PALETTE_FULL = $100192
PALETTE_READY = $100196
COUNT_PAL_READY = $10019a
INTENSITY = $10019c
TIME_RANK = $10019e
DICTIONARY_TONES = $101000
BUFFER_TONES = $102000

waiting_visual:
    move.w #1,INC
    move.l PALETTE_READY,d0
    beq without_transfer
    move.l d0,a0
    lea $400200,a1
    move.w COUNT_PAL_READY,d7

transfer_tones:
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    dbra d7,transfer_tones
    clr.l PALETTE_READY

without_transfer:
    jsr op_coin
    tst.b d0
    beq without_piece
    tst.w WITH_PIECE
    bne waiting_credit
    move.w #1,WITH_PIECE
    move.w #1581,TURN
    move.l #FADE_CREDIT,FADE_CURRENT
    bra screen_title

waiting_credit:
    cmpi.w #1614,TURN
    bcc entries
    bra advance_turn

without_piece:
    tst.w TURN
    beq begin_turn
    cmpi.w #14057,TURN
    bcs advance_turn
    tst.b $10fd82
    beq begin_turn
    jmp render_slot

begin_turn:
    move.w #612,TURN
    move.l #FADES_DEMO,FADE_CURRENT
    bra screen_arika

advance_turn:
    jsr rhythm_demo
    beq output_demo
    cmpi.w #6469,d0
    bcs sequence_logos
    cmpi.w #8222,d0
    bcc continue_demo
    subi.w #5857,d0

sequence_logos:
    cmpi.w #612,d0
    beq screen_arika
    cmpi.w #919,d0
    beq screen_capcom
    cmpi.w #1220,d0
    beq presentation_port
    cmpi.w #1581,d0
    beq screen_title
    cmpi.w #1972,d0
    beq screen_authors

continue_demo:
    cmpi.w #2365,d0
    beq screen_bases
    cmpi.w #4159,d0
    beq screen_floor
    cmpi.w #4914,d0
    beq screen_hole
    cmpi.w #8222,d0
    beq screen_s3
    cmpi.w #13305,d0
    bcs first_ranking
    subi.w #7589,d0

first_ranking:
    cmpi.w #5716,d0
    beq screen_ranking
    cmpi.w #5982,d0
    bcs without_scores
    cmpi.w #6469,d0
    bcc without_scores
    move.w d0,TIME_RANK
    bsr ranking_lit

without_scores:
    tst.l POSE_CURRENT
    beq without_pose
    move.l POSE_CURRENT,a0
    move.w TURN,d0
    cmpi.w #13305,d0
    bcs check_pose
    subi.w #7589,d0

check_pose:
    cmp.w (a0),d0
    bne without_pose
    bsr place_attributes

without_pose:
    move.l FADE_CURRENT,a0
    move.w TURN,d0
    cmp.w (a0),d0
    bne invite_demo
    addq.w #2,a0
    move.w (a0)+,d0
    move.l a0,FADE_CURRENT
    bsr compute_fade

invite_demo:
    tst.w TITLE_VISIBLE
    beq output_demo
    cmpi.w #1583,TURN
    bcs output_demo
    cmpi.w #1942,TURN
    bcs entries
    cmpi.w #7438,TURN
    bcs mask_invite
    cmpi.w #7440,TURN
    bcs output_demo
    cmpi.w #7799,TURN
    bcs entries
    bra mask_invite

entries:
    jmp shown_menu

mask_invite:
    tst.w TITLE_VISIBLE
    beq output_demo
    clr.w TITLE_VISIBLE
    move.w #$8200+BLOCKS2,ADDR
    moveq #20,d7
    moveq #0,d0
    lea DATA,a1

end_invite:
    move.w d0,(a1)
    dbra d7,end_invite

output_demo:
    move.w #32,INC
    rts

screen_arika:
    lea PLAN_ARIKA,a0
    bra plan_unique

screen_capcom:
    lea PLAN_CAPCOM,a0
    bra plan_unique

presentation_port:
    jmp screen_port

screen_authors:
    lea PLAN_AUTHORS,a0
    bra plan_unique

screen_title:
    lea PLAN_TITLE,a0

plan_unique:
    clr.l POSE_CURRENT
    bra replace_scene

screen_bases:
    move.l #POSES_BASES,POSE_CURRENT
    bra screen_progress

screen_floor:
    move.l #POSES_FLOOR,POSE_CURRENT
    bra screen_progress

screen_hole:
    move.l #POSES_HOLE,POSE_CURRENT
    bra screen_progress

screen_s3:
    move.l #POSES_S3,POSE_CURRENT

screen_progress:
    lea PLAN_PROGRESS,a0
    bra replace_scene

screen_ranking:
    move.l #POSES_SCORES,POSE_CURRENT
    lea PLAN_SCORES,a0

replace_scene:
    lea DATA,a1
    move.w #$8201,ADDR
    moveq #0,d0
    move.w #327,d7

mask_backdrop:
    move.w d0,(a1)
    dbra d7,mask_backdrop
    move.w #$7002+33*32+24,ADDR
    move.w #32,INC
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w #1,INC
    lea $400200,a1
    move.w #238,d7

empty_tones:
    move.l d0,(a1)+
    move.l d0,(a1)+
    move.l d0,(a1)+
    move.l d0,(a1)+
    move.l d0,(a1)+
    move.l d0,(a1)+
    move.l d0,(a1)+
    move.l d0,(a1)+
    dbra d7,empty_tones
    lea DATA,a1
    move.w (a0)+,d7
    move.w (a0)+,d6
    addq.w #2,a0
    move.w (a0)+,TITLE_VISIBLE
    moveq #1,d1

new_column:
    move.w d1,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w d1,d0
    lsl.w #6,d0
    move.w d0,ADDR
    move.w (a0)+,d5

new_tile:
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    dbra d5,new_tile
    addq.w #1,d1
    dbra d7,new_column
    move.l a0,PALETTE_PLAN
    move.w (a0)+,d0
    addq.w #1,d0
    mulu #3,d0
    addq.w #1,d0
    andi.w #$fffe,d0
    move.w (a0)+,d1
    addq.w #1,d1
    lsl.w #5,d1
    adda.w d0,a0
    adda.w d1,a0
    move.l a0,PALETTE_FULL
    tst.w d6
    beq output_demo
    move.w #$8400+80,ADDR
    moveq #0,d0
    moveq #19,d7

column_moving:
    move.w d0,(a1)
    addi.w #2048,d0
    dbra d7,column_moving
    move.w #$8200+80,ADDR
    moveq #19,d7

size_moving:
    move.w #$f80e,(a1)
    dbra d7,size_moving
    move.w #80*64,ADDR
    move.w #639,d7
    moveq #0,d0

background_moving:
    move.w d0,(a1)
    move.w d0,(a1)
    dbra d7,background_moving
    move.l POSE_CURRENT,a0
    cmpi.w #5780,(a0)
    beq output_demo
    move.w #0,$401fe2
    move.w #$7fff,$401fe4
    lea COLUMNS_CONTROLLER,a2
    move.w #$8400+100,ADDR
    moveq #16,d7

reflections_x:
    move.w (a2)+,(a1)
    dbra d7,reflections_x
    move.w #$8200+100,ADDR
    moveq #16,d7

reflections_y:
    move.w #$d802,(a1)
    dbra d7,reflections_y
    bsr place_attributes
    bra output_demo

place_attributes:
    lea CELLS_DEMO,a2
    lea DATA,a1
    addq.w #2,a0
    move.w (a0)+,d7
    moveq #0,d1

pose_next:
    move.w (a0)+,d0
    beq position_controller
    move.b d0,d1
    add.w d1,d1
    move.w (a2,d1.w),ADDR
    move.w (a0)+,(a1)
    andi.w #$ff00,d0
    ori.w #48,d0
    move.w d0,(a1)
    moveq #0,d1
    bra continue_position

position_controller:
    lea REFLECTIONS_CONTROLLER,a3
    adda.w (a0)+,a3
    move.w (a3)+,d2

detail_controller:
    move.w (a3)+,ADDR
    move.w (a3)+,(a1)
    move.w (a3)+,(a1)
    dbra d2,detail_controller

continue_position:
    dbra d7,pose_next
    move.l a0,POSE_CURRENT
    rts

compute_fade:
    move.w d0,INTENSITY
    bne fade_intermediate
    move.l PALETTE_FULL,a0
    move.w (a0)+,COUNT_PAL_READY
    move.l a0,PALETTE_READY
    rts

fade_intermediate:
    lea CHANNEL_DEMO,a1
    mulu #192,d0
    adda.w d0,a1
    lea 64(a1),a2
    lea 128(a1),a3
    move.l PALETTE_PLAN,a0
    move.w (a0)+,d7
    move.w (a0)+,d6
    move.w d6,COUNT_PAL_READY
    lea DICTIONARY_TONES,a4
    moveq #0,d0

fade:
    move.b (a0)+,d0
    move.w (a1,d0.w),d1
    move.b (a0)+,d0
    or.w (a2,d0.w),d1
    move.b (a0)+,d0
    or.w (a3,d0.w),d1
    move.w d1,(a4)+
    dbra d7,fade
    move.l a0,d0
    btst #0,d0
    beq alignment_tones
    addq.w #1,a0

alignment_tones:
    lea DICTIONARY_TONES,a4
    lea BUFFER_TONES,a3

broadcast_tones:
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    move.w (a0)+,d1
    move.w (a4,d1.w),(a3)+
    dbra d6,broadcast_tones
    move.l #BUFFER_TONES,PALETTE_READY
    rts

ranking_lit:
    cmpi.w #5982,d0
    bne reflection_table
    clr.l POSE_CURRENT
    move.w #$8200+80,ADDR
    moveq #19,d7
    moveq #0,d1
    lea DATA,a1

spread_strips:
    move.w d1,(a1)
    dbra d7,spread_strips
    jsr PREPARE_RANKS
    moveq #124,d1
    move.w #179,d7

label_score:
    move.w d1,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w d1,d0
    lsl.w #6,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addq.w #1,d1
    dbra d7,label_score
    move.w TIME_RANK,d0

reflection_table:
    subi.w #5982,d0
    cmpi.w #124,d0
    bhi shadow_table
    lea LIGHT_SCORES,a0
    bra shades_table

shadow_table:
    move.w INTENSITY,d0
    lea END_SCORES,a0

shades_table:
    mulu #192,d0
    adda.w d0,a0
    lea $400000+136*32,a1
    moveq #5,d7

light_strip:
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    dbra d7,light_strip
    rts
