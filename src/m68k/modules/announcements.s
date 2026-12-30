; Versus banners and status signals.

; @timing fixed
    bra banners_begin
    bra banners_end
    bra banners_series
    bra banners_output
    bra volleys_round
; @timing relax
RIBBON = PROJ2
CARTRIDGE_MG = PROJ2+90
SERIES_MG = PROJ2+97
WORD_END_MG = PROJ2+102

banners_ink:
    lea $400000+156*32,a2

banners_palette:
    moveq #7,d0

banners_ink_next:
    move.l (a0)+,(a2)+
    dbra d0,banners_ink_next
    rts

banners_begin:
    move.w #1,INC
    lea DATA,a1
    tst.w MG_AGE
    beq banners_clock
    cmpi.w #218,COUNTIN
    bhi banners_return
    beq banners_init_challenge
    cmpi.w #192,COUNTIN
    bcc banners_input_challenge

banners_clock:
    move.w COUNTIN,d0
    cmpi.w #210,d0
    bhi banners_return
    cmpi.w #101,d0
    bcc banners_challenge
    cmpi.w #100,d0
    beq banners_empty
    cmpi.w #40,d0
    beq banners_prepare_go
    cmpi.w #89,d0
    bhi banners_return
    cmpi.w #70,d0
    bhi banners_input
    beq banners_pose
    cmpi.w #28,d0
    bhi banners_return
    cmpi.w #14,d0
    bhi banners_open
    beq banners_empty

banners_return:
    move.w #32,INC
    rts

banners_challenge:
    tst.w MG_AGE
    beq banners_sign
    bsr banners_sparks
    move.w COUNTIN,d0

banners_sign:
    move.w #210,d1
    sub.w d0,d1
    andi.l #65535,d1
    divu #30,d1
    swap d1
    cmpi.w #15,d1
    bls banners_to_or
    neg.w d1
    addi.w #29,d1

banners_to_or:
    lsl.w #5,d1
    lea MG_TONE_CHALLENGE,a0
    adda.w d1,a0
    bsr banners_ink
    move.w #RIBBON,d1
    move.w #36*128,d2
    move.w #(503-112)*128+1,d3
    moveq #0,d4
    moveq #15,d5
    move.w #MG_CHALLENGE,d6
    move.w #156*256+MG_CHALLENGE_BANK,d7
    jsr banner
    bra banners_return

banners_empty:
    bsr banners_clear
    bra banners_return

banners_clear:
    move.w #$8200+RIBBON,ADDR
    moveq #87,d0
    moveq #0,d1

banners_mask:
    move.w d1,(a1)
    dbra d0,banners_mask
    move.w #$8000+RIBBON,ADDR
    moveq #87,d0
    move.w #$fff,d1

banners_restore:
    move.w d1,(a1)
    dbra d0,banners_restore
    rts

banners_pose:
    bsr banners_clear
    lea MG_TONE_READY,a0
    bsr banners_ink
    move.w #RIBBON,d1
    move.w #64*128,d2
    move.w #(503-96)*128+3,d3
    moveq #2,d4
    moveq #11,d5
    move.w #MG_READY,d6
    move.w #156*256+MG_READY_BANK,d7
    jsr banner
    bra banners_return

banners_prepare_go:
    lea MG_GO_ZOOM,a3
    move.w #(RIBBON+40)*64,d1
    moveq #31,d5

zoom_go_col:
    move.w d1,ADDR
    moveq #11,d4

zoom_go_line:
    moveq #0,d0
    move.w #156*256+MG_GO_BANK,d7
    move.b (a3)+,d0
    bmi zoom_go_end
    addi.w #MG_GO,d0
    bra zoom_go_direct

zoom_go_end:
    addi.w #MG_END_GO-128,d0
    move.w #156*256+MG_END_GO_BANK,d7

zoom_go_direct:
    move.w d0,(a1)
    move.w d7,(a1)
    dbra d4,zoom_go_line
    bsr zoom_empty
    dbra d5,zoom_go_col
    bra banners_return

zoom_empty:
    moveq #4,d4
    moveq #0,d0

zoom_empty_line:
    move.w d0,(a1)
    move.w d0,(a1)
    dbra d4,zoom_empty_line
    addi.w #64,d1
    rts

banners_input:
    moveq #89,d1
    sub.w d0,d1
    mulu #976,d1
    lea READY_MAP,a0
    adda.w d1,a0
    lea $400000+TINT_CUBES*32,a2
    moveq #63,d1

banners_shades:
    move.l (a0)+,(a2)+
    dbra d1,banners_shades
    move.w #RIBBON*64,d1
    moveq #19,d2

banners_plates:
    move.w d1,ADDR
    moveq #17,d3

banners_hollow:
    move.w (a0)+,(a1)
    dbra d3,banners_hollow
    addi.w #64,d1
    dbra d2,banners_plates
    move.w #$8400+RIBBON,ADDR
    move.w #0,(a1)
    move.w #$8200+RIBBON,ADDR
    move.w #(496-44)*128+9,(a1)
    moveq #18,d0

banners_links:
    move.w #64,(a1)
    dbra d0,banners_links
    bra banners_return

banners_open:
    cmpi.w #28,d0
    bne zoom_go_continue
    bsr banners_clear

zoom_go_continue:
    lea MG_FADE_GO,a0
    lea MG_POSES_GO,a3
    moveq #28,d0
    sub.w COUNTIN,d0
    move.w #RIBBON+40,d6
    moveq #31,d5

banners_zoom:
    move.w d0,d1
    lsr.w #1,d0
    lsl.w #5,d0
    adda.w d0,a0
    bsr banners_ink
    lsl.w #3,d1
    adda.w d1,a3
    move.w (a3)+,d2
    move.w (a3)+,d3
    move.w (a3)+,d1
    move.w (a3)+,d4
    addi.w #$8000,d6
    move.w d6,ADDR
    move.w d5,d0

banners_zoom_write:
    move.w d1,(a1)
    eor.w d4,d1
    dbra d0,banners_zoom_write
    addi.w #$400,d6
    move.w d6,ADDR
    move.w d2,(a1)
    subi.w #$200,d6
    move.w d6,ADDR
    move.w d3,(a1)
    subq.w #1,d5
    moveq #64,d0

banners_zoom_link:
    move.w d0,(a1)
    dbra d5,banners_zoom_link
    bra banners_return

banners_end:
    move.w #1,INC
    lea DATA,a1
    cmpi.w #202,SESSION
    bcc banners_after
    cmpi.w #110,J1+PH
    bcs banners_right
    move.w #$8200+BLOCKS1+20,ADDR
    bsr banners_hide_next

banners_right:
    cmpi.w #110,J2+PH
    bcs banners_register
    move.w #$8200+BLOCKS2+20,ADDR
    bsr banners_hide_next

banners_register:
    cmpi.w #2,SESSION
    bcs banners_return
    cmpi.w #2,SESSION
    bne banners_color
    tst.w MG_TIE
    bne banners_color
    lea MG_TONE_SQUARE,a0
    lea $400000+249*32,a2
    bsr banners_palette
    move.w #SERIES_MG+4,d1
    move.w #110*128,d2
    cmpi.w #1,MG_CONTINUE
    beq banners_square
    move.w #202*128,d2

banners_square:
    move.w #(503-33)*128+1,d3
    moveq #0,d4
    moveq #0,d5
    move.w #MG_SQUARE,d6
    move.w #249*256+MG_SQUARE_BANK,d7
    jsr banner
    bra banners_color

banners_tint:
    lea MG_TONE_ISSUE,a0
    move.w SESSION,d0
    addq.w #1,d0
    btst #1,d0
    beq banners_flash
    adda.w #32,a0

banners_flash:
    bra banners_ink

banners_color:
    bsr banners_tint
    move.w #CARTRIDGE_MG,d1
    moveq #1,d2
    bsr banners_word
    moveq #2,d2
    bsr banners_word
    bra banners_return

banners_hide_next:
    move.w #0,(a1)
    move.w #0,(a1)
    move.w #0,(a1)
    rts

banners_word:
    move.w #37*128,d0
    move.w #MG_ISSUE,d6
    move.w #(503-114)*128+1,d3
    tst.w MG_TIE
    beq banners_decision
    addq.w #6,d6
    subi.w #5*128,d0
    subi.w #128,d3
    bra banners_position

banners_decision:
    cmp.w MG_LOSER,d2
    bne banners_position
    addq.w #3,d6
    subi.w #3*128,d0

banners_position:
    cmpi.w #2,d2
    bne banners_word_g
    addi.w #204*128,d0

banners_word_g:
    move.w d0,d2
    moveq #0,d4
    moveq #2,d5
    move.w #156*256+MG_ISSUE_BANK,d7
    jmp banner

banners_after:
    cmpi.w #202,SESSION
    bne banners_toggle
    move.w #$8200+SERIES_MG+4,ADDR
    move.w #0,(a1)
    move.w #$8200+BAR1,ADDR
    moveq #7,d0

banners_background_gauge:
    move.w #0,(a1)
    dbra d0,banners_background_gauge
    move.w #$8200+CARTRIDGE_MG,ADDR
    bsr banners_hide_next
    bsr banners_hide_next
    move.w #$8200+BLOCKS1,ADDR
    cmpi.w #1,MG_CONTINUE
    beq banners_well_empty
    move.w #$8200+BLOCKS2,ADDR

banners_well_empty:
    moveq #19,d0
    moveq #0,d1

banners_hidden:
    move.w d1,(a1)
    dbra d0,banners_hidden
    cmpi.w #1,MG_LOSER
    beq banners_time_fixed
    clr.l FRAC
    clr.w MINUTES
    jsr stopwatch

banners_time_fixed:
    move.w #1,INC
    lea DATA,a1
    bsr banners_win
    jsr MG_REDUCED+16
    bra banners_return

banners_toggle:
    cmpi.w #203,SESSION
    bne banners_lost
    move.w #$8200+CARTRIDGE_MG,ADDR
    bsr banners_hide_next
    bsr banners_hide_next
    bra banners_return

banners_lost:
    bsr banners_end_place
    bra banners_return

banners_series:
    tst.w MG_WAITING
    beq banners_series_end
    subq.w #1,MG_WAITING
    beq banners_reinvite
    lea END_PALETTE,a0
    lea $400000+TONE_DEFEAT*32,a2
    bsr banners_palette
    bsr banners_end_place
    bra banners_win

banners_reinvite:
    move.w #1,MG_SHOWN
    move.w #$8200+WORD_END_MG,ADDR
    moveq #4,d0

banners_empty_end:
    move.w #0,(a1)
    dbra d0,banners_empty_end

banners_series_end:
    rts

banners_end_place:
    move.w #11*256,d7
    move.w MG_TICK,d0
    cmpi.b #2,PLAYERS
    beq banners_tick_done
    tst.w COUNTIN
    bne banners_tick_done
    addq.w #1,d0

banners_tick_done:
    btst #1,d0
    beq banners_end_y
    move.w #TONE_DEFEAT*256,d7
    cmpi.b #2,PLAYERS
    bne banners_end_y
    move.w #TONE_DUEL*256,d7

banners_end_y:
    move.w #WORD_END_MG,d1
    move.w #18*128,d2
    cmpi.w #1,MG_LOSER
    beq banners_game_over
    addi.w #204*128,d2

banners_game_over:
    move.w #(503-114)*128+1,d3
    moveq #0,d4
    moveq #4,d5
    move.w #LOST_END,d6
    jmp banner

banners_win:
    lea MG_TONE_SERIES,a0
    lea $400000+TONE_WINS*32,a2
    bsr banners_palette
    move.w #SERIES_MG,d1
    move.w #20*128,d2
    move.w #(503-212)*128+1,d3
    move.w #MG_SERIES,d6
    cmpi.b #2,PLAYERS
    bne banners_size_resume
    cmpi.w #1,MG_CONTINUE
    beq banners_digit
    addi.w #260*128,d2
    bra banners_digit

banners_size_resume:
    move.w #38*128,d2
    move.w #(503-207)*128+1,d3
    addq.w #2,d6
    cmpi.w #1,MG_CONTINUE
    beq banners_digit
    addi.w #230*128,d2

banners_digit:
    moveq #0,d4
    moveq #1,d5
    move.w #TONE_WINS*256+MG_SERIES_BANK,d7
    cmpi.w #1,MG_WINS
    bhi banners_plural
    jmp banner

banners_plural:
    move.w d2,-(a7)
    move.w d6,-(a7)
    subi.w #MG_SERIES,d6
    lsr.w #1,d6
    addi.w #MG_PLURAL,d6
    moveq #0,d5
    jsr banner
    move.w (a7)+,d6
    addq.w #1,d6
    moveq #0,d5
    jsr banner
    move.w (a7)+,d2
    moveq #0,d0
    move.w MG_WINS,d0
    moveq #1,d5
    move.w #VALUES,d6
    move.w #10*256,d7
    addi.w #128,d2
    jmp decimal_solo

banners_output:
    jsr verdict_output
    tst.w d0
    bne banners_output_end
    cmpi.w #230,SESSION
    bhi banners_output_end
    move.w #BLOCKS1,d6
    cmpi.w #1,MG_LOSER
    beq banners_output_side
    move.w #BLOCKS2,d6

banners_output_side:
    cmpi.w #230,SESSION
    beq banners_output_ended
    cmpi.w #203,SESSION
    bne banners_projection
    lea MG_LOSER,a3
    move.w #PROJ1,d5
    cmpi.w #BLOCKS1,d6
    beq banners_output_plan
    move.w #PROJ2,d5

banners_output_plan:
    jsr switch_plan
    move.w #1,INC
    lea MG_TONE_ANGLE,a0
    lea $400000+249*32,a2
    bsr banners_palette
    lea MG_PLAN,a0
    move.w #BACKDROP*64,d1
    moveq #6,d3

banners_output_column:
    move.w d1,ADDR
    moveq #23,d0

banners_output_line:
    move.w (a0)+,(a1)
    dbra d0,banners_output_line
    moveq #0,d0
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    addi.w #64,d1
    dbra d3,banners_output_column
    jsr MG_BORDER

banners_projection:
    move.w SESSION,d0
    subi.w #203,d0
    mulu #36,d0
    lea MG_LUT,a0
    moveq #-16,d5
    cmpi.w #BLOCKS1,d6
    beq banners_proj_backdrop
    lea MG_TOGGLE,a0
    move.w #204-16,d5

banners_proj_backdrop:
    adda.w d0,a0
    moveq #0,d4
    move.b (a0)+,d4
    lsl.w #8,d4
    moveq #0,d7
    move.b (a0)+,d7
    move.w #BACKDROP,d1
    moveq #6,d3

banners_proj_background:
    bsr banners_proj_xy
    addi.w #9*128+12,d2
    bsr banners_proj_position
    dbra d3,banners_proj_background
    move.w d6,d1
    moveq #9,d3

banners_proj_stack:
    bsr banners_proj_xy
    addi.w #10-6*128,d2
    bsr banners_proj_position
    subi.w #8*128,d2
    bsr banners_proj_position
    dbra d3,banners_proj_stack
    jsr MG_SIDE
    bra banners_proj_position

banners_output_end:
    rts

banners_proj_xy:
    moveq #0,d0
    move.b (a0)+,d0
    add.w d5,d0
    lsl.w #7,d0
    moveq #0,d2
    move.b (a0)+,d2
    move.b d2,d4
    lsl.b #1,d4
    ori.b #$e1,d4
    lsr.w #4,d2
    add.w d7,d2
    neg.w d2
    addi.w #503,d2
    lsl.w #7,d2
    rts

banners_proj_position:
    addi.w #$8000,d1
    move.w d1,ADDR
    move.w d4,(a1)
    addi.w #$200,d1
    move.w d1,ADDR
    move.w d2,(a1)
    addi.w #$200,d1
    move.w d1,ADDR
    move.w d0,(a1)
    subi.w #$83ff,d1
    rts

banners_output_ended:
    move.w #$8200+BACKDROP,ADDR
    moveq #6,d0
    moveq #0,d2

banners_output_clear:
    move.w d2,(a1)
    dbra d0,banners_output_clear
    addi.w #$8200,d6
    move.w d6,ADDR
    moveq #19,d0

banners_output_extinguish:
    move.w d2,(a1)
    dbra d0,banners_output_extinguish
    move.w #$8200+BLOCKS2+20,ADDR
    move.w d2,(a1)
    rts

volleys_round:
    cmpi.w #202,SESSION
    bcc volley_without_text
    bsr banners_tint

volley_without_text:
    move.w #1,INC
    lea DATA,a1
    lea MG_FIRE,a4
    move.w #PROJ1+58,d6
    move.w #246*256,d7

volley_next_local:
    tst.w (a4)
    beq volley_end
    cmpi.w #221,SESSION
    bcs volley_animate
    move.w #1,(a4)

volley_animate:
    subq.w #1,(a4)
    beq volley_mask_versus
    moveq #60,d3
    sub.w (a4),d3
    bcc volley_game
    cmpi.w #63,(a4)
    bne volley_end
    move.w d6,d1
    lsl.w #6,d1
    move.w d1,ADDR
    move.w #18*16-1,d0
    moveq #0,d1

volley_clean:
    move.w d1,(a1)
    move.w d1,(a1)
    move.w d1,(a1)
    move.w d1,(a1)
    dbra d0,volley_clean
    bra volley_end

volley_game:
    jsr volley_hold
    bne volley_mask_versus
    move.w d7,d1
    lsr.w #3,d1
    lea $400000,a2
    adda.w d1,a2
    jsr volley_tints
    lea MG_QUARTERS,a0
    lea MG_ZOOMS,a2
    mulu #12,d3
    adda.w d3,a2
    move.w d6,-(a7)
    jsr volley_show
    addq.w #8,d6
    moveq #10,d5
    bsr volley_layer

volley_without_stripes:
    move.w (a7)+,d6
    bra volley_end

volley_mask_versus:
    move.w d6,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    moveq #17,d0
    moveq #0,d2

volley_hide:
    move.w d2,(a1)
    dbra d0,volley_hide
    subi.w #$200,d1
    move.w d1,ADDR
    moveq #17,d0
    move.w #$fff,d2

volley_zoom_initial:
    move.w d2,(a1)
    dbra d0,volley_zoom_initial

volley_end:
    addq.l #8,a4
    addi.w #256,d7
    addi.w #18,d6
    cmpi.w #PROJ1+112,d6
    bcs volley_next_local
    jsr volley_backdrop
    move.w #32,INC
    rts

volley_layer:
    move.w d6,d1
    addi.w #$8000,d1
    move.w d1,ADDR
    move.w (a2)+,d2
    andi.w #$fff,d2
    move.w d5,d4
    subq.w #1,d4
    move.w d4,d0

volley_zoom:
    move.w d2,(a1)
    dbra d0,volley_zoom
    addi.w #$400,d1
    move.w d1,ADDR
    move.w (a2)+,d3
    move.w 2(a4),d0
    sub.w d3,d0
    lsl.w #7,d0
    move.w d0,(a1)
    subi.w #$200,d1
    move.w d1,ADDR
    move.w #503,d0
    sub.w 4(a4),d0
    add.w d3,d0
    lsl.w #7,d0
    add.w (a2)+,d0
    move.w d0,(a1)
    move.w d4,d0
    subq.w #1,d0

volley_copy_local:
    move.w #64,(a1)
    dbra d0,volley_copy_local
    tst.w -6(a2)
    bmi volley_new
    rts

volley_new:
    jmp volley_trails

banners_init_challenge:
    lea MG_TONE_ANGLE,a0
    lea $400000+249*32,a2
    bsr banners_palette
    move.w #$8200+PROJ1,ADDR
    moveq #13,d0

banners_y_challenge:
    move.w #(503-23)*128+12,(a1)
    dbra d0,banners_y_challenge
    move.w #PROJ1*64,d1
    moveq #1,d2

banners_two_challenge:
    lea MG_PLAN,a0
    moveq #6,d3

banners_col_challenge:
    move.w d1,ADDR
    moveq #23,d0

banners_tile_challenge:
    move.w (a0)+,(a1)
    dbra d0,banners_tile_challenge
    addi.w #64,d1
    dbra d3,banners_col_challenge
    dbra d2,banners_two_challenge

banners_input_challenge:
    move.w #219,d0
    sub.w COUNTIN,d0
    sub.w MG_FIRST,d0
    bcc banners_cabinet
    moveq #0,d0

banners_cabinet:
    cmpi.w #22,d0
    bls banners_trajectory
    moveq #22,d0

banners_trajectory:
    lea banners_shifts,a0
    lsl.w #2,d0
    adda.w d0,a0
    move.w (a0)+,d6
    move.w (a0)+,d7
    cmpi.w #1,MG_FIRST
    beq banners_invite
    neg.w d6
    neg.w d7
    addi.w #226,d6
    addi.w #226,d7

banners_invite:
    move.w #$8400+PROJ1,ADDR
    move.w d7,d1
    bsr banners_position_challenge
    move.w d6,d1
    bsr banners_position_challenge
    move.w #$8400+BLOCKS1+20,ADDR
    addi.w #30,d6
    lsl.w #7,d6
    move.w d6,(a1)
    addi.w #2048,d6
    move.w d6,(a1)
    addi.w #2048,d6
    move.w d6,(a1)
    bra banners_clock

banners_position_challenge:
    subi.w #11,d1
    lsl.w #7,d1
    moveq #6,d0

banners_drawing_challenge:
    move.w d1,(a1)
    addi.w #2048,d1
    dbra d0,banners_drawing_challenge
    rts

banners_shifts:
    dc.w 113,340,113,340,113,283,113,227,113,198,113,184,113,177
    dc.w 87,186,68,193,53,199,43,203,35,206,29,208,24,210,20,211
    dc.w 18,212,16,213,15,215,13,215,13,215,12,215,12,215,11,215
SPARKS_MG = PROJ1+16

banners_sparks:
    moveq #0,d7
    move.w #210,d7
    sub.w COUNTIN,d7
    sub.w MG_FIRST,d7
    bcs sparks_end
    cmpi.w #33,d7
    bhi sparks_end
    beq sparks_empty
    tst.w d7
    bne sparks_tint
    lea $10a700,a4
    move.w #SPARKS_MG*64,d5
    moveq #69,d6

sparks_init:
    move.w (a4),d0
    andi.w #31,d0
    lsl.w #3,d0
    lea MG_DIRECTIONS,a0
    adda.w d0,a0
    move.w (a0)+,d1
    move.w (a0)+,d2
    move.w (a0)+,d3
    move.w (a0)+,d4
    cmpi.w #26,d6
    bcc sparks_line
    move.w 4(a4),d3
    andi.w #3,d3
    cmpi.w #3,d3
    bne sparks_diameter
    moveq #1,d3

sparks_diameter:
    addi.w #9,d3

sparks_line:
    addi.w #MG_RADIUS,d3
    addi.w #248*256,d4
    move.w d5,ADDR
    move.w d3,(a1)
    move.w d4,(a1)
    addi.w #64,d5
    btst #1,9(a4)
    beq sparks_speed
    dc.w $e241,$e242

sparks_speed:
    move.w d1,(a4)
    move.w d2,2(a4)
    move.w 12(a4),d0
    andi.w #3,d0
    move.w #152*128,d3
    move.w #(503-112)*128+1,d4

sparks_shift:
    add.w d1,d3
    add.w d2,d4
    dbra d0,sparks_shift
    andi.w #$ff80,d4
    addq.w #1,d4
    move.w d3,4(a4)
    move.w d4,6(a4)
    adda.w #16,a4
    dbra d6,sparks_init

sparks_tint:
    move.w d7,d0
    lsr.w #2,d0
    lsl.w #5,d0
    lea MG_SPARKS,a0
    adda.w d0,a0
    lea $400000+248*32,a2
    bsr banners_palette
    lea $10a700,a4
    move.w #$8400+SPARKS_MG,ADDR
    moveq #69,d6

sparks_x:
    move.w 4(a4),d0
    add.w (a4),d0
    move.w d0,4(a4)
    move.w d0,(a1)
    adda.w #16,a4
    dbra d6,sparks_x
    lea $10a700,a4
    move.w #$8200+SPARKS_MG,ADDR
    moveq #69,d6

sparks_y:
    move.w 6(a4),d0
    add.w 2(a4),d0
    move.w d0,6(a4)
    andi.w #$ff80,d0
    addq.w #1,d0
    cmpi.w #15,d7
    bcs sparks_register
    cmpi.w #26,d6
    bcc sparks_register
    moveq #0,d0

sparks_register:
    move.w d0,(a1)
    adda.w #16,a4
    dbra d6,sparks_y

sparks_end:
    rts

sparks_empty:
    move.w #$8200+SPARKS_MG,ADDR
    moveq #69,d6
    moveq #0,d0

sparks_hide:
    move.w d0,(a1)
    dbra d6,sparks_hide
    rts
