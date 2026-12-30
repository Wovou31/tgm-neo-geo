; Reuse spare sprite slots for the single-player HUD.

badge:
    lea DATA,a1
    move.w #1,INC
    bsr next_solo
    move.w #2,$2ffff0
    jsr CODE_GRADE
    move.w #0,$2ffff0

badge_stable:
    move.w #BLOCKS2,d1
    move.w 56(a5),d6
    cmpi.w #18,d6
    bne badge_initial
    move.w #END_GRADE,d6
    move.w #158*256,d7
    bra badge_position

badge_initial:
    tst.b TWENTY
    beq number_grade
    addi.w #18,d6

number_grade:
    mulu #12,d6
    addi.w #BADGES,d6

badge_position:
    move.w #(503-32)*128+2,d3
    moveq #1,d4

plan_grade:
    move.w #83*128,d2
    cmpi.b #2,REGISTERED
    bne side_grade
    move.w #210*128,d2

side_grade:
    moveq #1,d5
    jsr banner
    addi.w #256,d7
    cmpi.w #13*256,d7
    beq end_badge
    cmpi.w #161*256,d7
    bne plan_grade

end_badge:
    move.w #32,INC
    rts

hud:
    lea DATA,a1
    move.w #1,INC
    move.w #BLOCKS2+6,d1
    move.w #10*256,d7
    moveq #0,d6
    cmpi.w #500,LV(a5)
    bcc mode_or
    tst.b TWENTY
    beq mode_counters

mode_or:
    tst.w COUNT_BRAVO
    beq.s mode_or_ready
    tst.b BRAVO_OR
    bne.s mode_or_ready
    jsr ANIM_BRAVO+4
    move.w #BLOCKS2+6,d1

mode_or_ready:
    move.w #11*256,d7
    moveq #2,d6

mode_counters:
    move.w #62*128,d2
    cmpi.b #2,REGISTERED
    bne left_threshold
    move.w #210*128,d2
    addq.w #1,d6

left_threshold:
    move.w d6,-(a7)
    cmpi.w #18,56(a5)
    bne threshold_normal
    andi.w #1,d6
    mulu #9,d6
    addi.w #END_THRESHOLD,d6
    move.w #11*256,d7
    bra draw_threshold

threshold_normal:
    mulu #18,d6
    add.w 56(a5),d6
    mulu #9,d6
    addi.w #NEXT,d6

draw_threshold:
    move.w #(503-62)*128+3,d3
    moveq #2,d4
    moveq #2,d5
    jsr banner
    move.w (a7)+,d6
    move.w #10*256,d7
    cmpi.w #2,d6
    bcs label_points
    move.w #11*256,d7

label_points:
    mulu #6,d6
    addi.w #LABELS,d6
    move.w #86*128,d2
    cmpi.b #2,REGISTERED
    bne left_labels
    move.w #210*128,d2

left_labels:
    move.w #(503-133)*128+3,d3
    moveq #1,d5
    jsr banner
    move.w #STROKES,d6
    cmpi.w #11*256,d7
    bne choice_stroke
    addq.w #2,d6
    move.w FRAME+2,d0
    sub.w ORIGIN_INVITE,d0
    subq.w #2,d0
    andi.w #2,d0
    add.w d0,d6

choice_stroke:
    move.w #86*128,d2
    cmpi.b #2,REGISTERED
    bne left_stroke
    move.w #209*128,d2

left_stroke:
    move.w #(503-193)*128+1,d3
    moveq #0,d4
    moveq #1,d5
    move.w d7,-(a7)
    move.w #12*256,d7
    jsr banner
    move.w (a7)+,d7
    move.w #VALUES,d6
    cmpi.w #11*256,d7
    bne choice_digits
    addi.w #11,d6

choice_digits:
    move.l PTS(a5),d0
    cmpi.l #10000000,d0
    bcs in_limit
    move.l #9999999,d0

in_limit:
    move.w #102*128,d2
    cmpi.b #2,REGISTERED
    bne origin_pts
    move.w #210*128,d2
    cmpi.l #100000,d0
    bcs score_short
    addi.w #5120,d2
    cmpi.l #1000000,d0
    bcs origin_pts
    addi.w #1024,d2
    bra origin_pts

score_short:
    move.l d0,d3

length_score:
    divu #10,d3
    andi.l #65535,d3
    beq origin_pts
    addi.w #1024,d2
    bra length_score

origin_pts:
    move.w #(503-143)*128+1,d3
    moveq #6,d5
    bsr decimal_solo
    move.w #101*128,d2
    cmpi.b #2,REGISTERED
    bne origin_level
    move.w #224*128,d2

origin_level:
    moveq #0,d0
    move.w LV(a5),d0
    move.w #(503-182)*128+1,d3
    moveq #2,d5
    move.w d2,-(a7)
    bsr decimal_solo
    move.w (a7)+,d2
    moveq #0,d0
    move.w LV(a5),d0
    divu #100,d0
    addq.w #1,d0
    mulu #100,d0
    cmpi.w #1000,d0
    bcs limit_section
    move.w #999,d0

limit_section:
    move.w #(503-198)*128+1,d3
    moveq #2,d5
    bsr decimal_solo
    move.w #INVITATIONS,d6
    move.w #213*128,d2
    cmpi.b #2,REGISTERED
    bne side_invite
    move.w #9*128,d2
    addi.w #24,d6

side_invite:
    tst.w MG_WINS
    beq stride_of_series_duel
    jsr MG_INVITE
    tst.w MG_WAITING
    beq round_available
    move.w #32,INC
    rts

round_available:
    tst.w MG_SHOWN
    beq stride_of_series_duel
    clr.w MG_SHOWN
    move.w #END_PATIENCE,d6
    bra flash

stride_of_series_duel:
    cmpi.w #4,END_AGE
    bcs invite_input
    move.w #END_PATIENCE,d6
    bra flash

invite_input:
    tst.b $10fd82
    bne invite_credit
    tst.b CFG_TRAIN
    bne invite_empty
    bra invite_j2

invite_empty:
    moveq #0,d3
    bra invitation_visible

invite_credit:
    jsr read_balance
    tst.b d0
    beq flash

invite_j2:
    addi.w #12,d6

flash:
    move.w #(503-104)*128+2,d3
    move.w FRAME+2,d0
    sub.w ORIGIN_INVITE,d0
    addq.w #1,d0
    andi.w #127,d0
    cmpi.w #96,d0
    bcs invitation_visible
    moveq #0,d3

invitation_visible:
    moveq #1,d4
    moveq #5,d5
    moveq #0,d7
    jsr banner
    move.w #32,INC
    rts

decimal_solo:
    moveq #0,d4

digit_solo:
    cmpi.l #655360,d0
    bcs division_normal
    divu #1000,d0
    move.l d0,d4
    mulu #100,d0
    swap d4
    andi.l #65535,d4
    divu #10,d4
    add.w d4,d0
    swap d4
    bra drawing_digit

division_normal:
    divu #10,d0
    move.l d0,d4
    swap d4
    andi.l #65535,d0
    bra drawing_digit

continue_digit:
    tst.l d0
    bne digit_solo
    moveq #10,d4

drawing_digit:
    move.l d0,-(a7)
    move.w d5,-(a7)
    move.w d6,-(a7)
    add.w d4,d6
    moveq #0,d4
    moveq #0,d5
    jsr banner
    move.w (a7)+,d6
    move.w (a7)+,d5
    move.l (a7)+,d0
    subi.w #3072,d2
    dbra d5,continue_digit
    rts
WORD_NEXT = $ff1f

next_solo:
    move.w #WORD_NEXT,d0
    move.w #10*256+16,d1
    tst.b TWENTY
    bne next_solo_or
    cmpi.w #500,LV(a5)
    bcs letters_next

next_solo_or:
    addq.w #2,d0
    addi.w #256,d1

letters_next:
    move.w #(BLOCKS1+23)*64,ADDR
    move.w d0,(a1)
    move.w d1,(a1)
    addq.w #1,d0
    move.w #(BLOCKS1+24)*64,ADDR
    move.w d0,(a1)
    move.w d1,(a1)
    rts
