; Resolve the winner, round transition and return to solo.

; @timing fixed
    bra round_before
    bra round_continue
    bra round_invite
    bra round_send
; @timing relax

round_flight_test:
    cmpi.w #230,SESSION
    bhi round_flight_end
    jmp MG_FLIGHT

round_flight_end:
    rts

round_before:
    cmpi.w #12,COUNTIN
    bne round_in_waiting
    lea MOVING_PAL+(TINT_CUBES-157)*32,a0
    lea $400000+TINT_CUBES*32,a2
    moveq #63,d0

round_render_cubes:
    move.l (a0)+,(a2)+
    dbra d0,round_render_cubes

round_in_waiting:
    cmpi.b #2,PLAYERS
    beq round_dual
    tst.w MG_RESUME
    beq round_solo
    bsr round_random
    jsr generate
    move.l d0,RNGFX
    cmpi.w #168,COUNTIN
    beq round_plan_solo

round_solo:
    jmp launch_solo

round_dual:
    jsr random_challenge
    tst.w MG_AGE
    beq round_without_challenge
    cmpi.w #219,COUNTIN
    bne round_central
    tst.w MG_JOIN
    beq round_without_challenge
    jsr sliding_solo
    bra round_without_challenge

round_central:
    cmpi.w #218,COUNTIN
    bne round_reposition
    bsr round_setup

round_reposition:
    cmpi.w #99,COUNTIN
    bne round_without_challenge
    jsr restore_duel

round_without_challenge:
    cmpi.w #100,COUNTIN
    bne round_previews
    lea DATA,a1
    move.w #1,INC
    lea $101000,a5
    move.w #BLOCKS1*64,d5
    jsr selection_grid
    move.w #1,INC
    lea $101400,a5
    move.w #BLOCKS2*64,d5
    jsr selection_grid
    move.w #5,$2ffff0
    lea MG_INDEX,a0
    lea MG_LUT,a1
    move.w #9*MG_COUNT_INDEX-1,d0

round_index:
    move.w (a0)+,(a1)+
    dbra d0,round_index

round_previews:
    cmpi.w #99,COUNTIN
    bne round_ready
    lea $101000,a6
    move.l a6,a5
    move.w #$7046,d7
    jsr refresh_moving
    lea 1024(a6),a5
    move.w #$7386,d7
    jsr refresh_moving
    jsr gauges
    move.w #1,INC
    lea DATA,a1
    move.w #$8200+BLOCKS1,ADDR
    moveq #19,d0
    moveq #0,d1

zoom_release_left:
    move.w d1,(a1)
    dbra d0,zoom_release_left
    move.w #$8200+BLOCKS2,ADDR
    moveq #19,d0

zoom_release_right:
    move.w d1,(a1)
    dbra d0,zoom_release_right

round_ready:
    move.w #2,$2ffff0
    jsr MG_FLASH
    move.w #6,$2ffff0
    jsr MG_COUNT
    move.w #98,d0
    sub.w COUNTIN,d0
    cmpi.w #36,d0
    bhi round_zoom
    beq round_restore_plan
    bsr round_intensity
    bra round_zoom

round_restore_plan:
    lea MG_LUT,a3
    move.w #MG_COUNT_BACKGROUND-1,d0

round_restore:
    lea PAL2-512,a0
    lea $400000,a1
    move.w (a3)+,d1
    adda.w d1,a0
    adda.w d1,a1
    adda.w #16,a3
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    dbra d0,round_restore

round_zoom:
    move.w #0,$2ffff0
    rts

round_send:
    clr.l MG_TIE
    clr.l MG_FIRE
    clr.l MG_FIRE+8
    clr.l MG_FIRE+16
    clr.l MG_SHOT
    jsr empty_pairs
    clr.w MG_BUTTON
    clr.w MG_AGE
    moveq #1,d0
    cmpi.w #110,J1+PH
    bcs round_left
    cmpi.w #110,J2+PH
    bcs round_selected
    move.w #1,MG_TIE
    cmpi.w #2,MG_FIRST
    beq round_selected

round_left:
    moveq #2,d0

round_selected:
    move.w d0,MG_LOSER
    eori.w #3,d0
    move.w d0,MG_CONTINUE
    cmp.w MG_FIRST,d0
    beq round_won
    clr.w MG_WINS

round_won:
    cmpi.w #99,MG_WINS
    bcc round_maximum
    addq.w #1,MG_WINS

round_maximum:
    rts

round_invite:
    move.w d1,-(a7)
    move.w d2,-(a7)
    move.w d6,-(a7)
    move.w #6,$2ffff0
    jsr MG_NUMBER
    move.w #0,$2ffff0
    move.w (a7)+,d6
    move.w (a7)+,d2
    move.w (a7)+,d1
    rts

round_random:
    addq.w #1,MG_TICK
    move.l RNGFX,d0
    jsr generate
    move.l d0,d3
    swap d3
    andi.w #32767,d3
    addq.w #1,d3
    add.w MG_SEED,d3
    move.w d3,MG_SEED
    rts

round_continue:
    bsr round_random
    move.l d0,RNGFX
    cmpi.w #301,SESSION
    beq round_solo_next
    cmpi.w #200,SESSION
    bcc round_end
    tst.w MG_TIE
    bne round_frame
    lea J1,a5
    cmpi.w #1,MG_CONTINUE
    beq round_active
    lea J2,a5

round_active:
    moveq #0,d6
    jsr count_piece
    moveq #0,d0
    move.w MG_TICK,d0
    divu #25,d0
    swap d0
    move.b EDGE,d1
    cmpi.w #1,MG_CONTINUE
    beq round_keys
    move.b EDGE+1,d1

round_keys:
    andi.b #$3f,d1
    beq round_regular
    addq.w #1,MG_BUTTON
    cmpi.w #5,MG_BUTTON
    bcs round_regular
    moveq #0,d0

round_regular:
    tst.w d0
    bne round_end
    cmpi.w #4,MG_BUTTON
    bcs round_fire
    clr.w MG_BUTTON

round_fire:
    bsr round_launch
    move.w #1,MG_SHOT
    bra round_random_grid

round_end:
    cmpi.w #200,SESSION
    bcs round_shuffle
    moveq #-1,d6
    tst.w MG_SHOT
    beq round_frame

round_shuffle:
    move.l RNGFX,d0
    tst.w MG_SHOT
    beq round_random_grid
    addq.w #2,d6
    clr.w MG_SHOT

round_random_grid:
    jsr generate
    dbra d6,round_random_grid
    move.l d0,RNGFX

round_frame:
    move.w SESSION,d0
    subi.w #199,d0
    cmpi.w #2,d0
    bhi round_after_verdict
    lea J1,a0
    cmpi.w #1,MG_LOSER
    beq round_phase
    lea J2,a0

round_phase:
    addi.w #113,d0
    cmpi.w #115,d0
    bne round_status
    addq.w #1,d0

round_status:
    move.w d0,PH(a0)
    cmpi.w #114,d0
    bne round_after_verdict
    lea J1,a0
    cmpi.w #1,MG_CONTINUE
    beq round_reset
    lea J2,a0

round_reset:
    jsr verdict_reset

round_after_verdict:
    cmpi.w #202,SESSION
    bne round_switch
    lea END_PALETTE,a0
    lea $400000+TONE_DUEL*32,a2
    jsr bravo_palette
    lea BASEPAL,a0
    lea $400000,a2
    moveq #127,d0

round_palettes:
    move.l (a0)+,(a2)+
    dbra d0,round_palettes
    lea MOVING_PAL,a0
    lea $400000+157*32,a2
    move.w #687,d0

round_moving:
    move.l (a0)+,(a2)+
    dbra d0,round_moving

round_switch:
    move.w #6,$2ffff0
    jsr MG_RESULT
    tst.w MG_TIE
    bne round_sort
    move.w #1,INC
    lea DATA,a1
    jsr volley_first_plan
    move.w #32,INC

round_sort:
    move.w #0,$2ffff0

round_next:
    addq.w #1,SESSION
    rts

round_launch:
    lea MG_FIRE,a4
    adda.w MG_VOLLEY,a4
    addq.w #8,MG_VOLLEY
    cmpi.w #24,MG_VOLLEY
    bcs round_new
    clr.w MG_VOLLEY

round_new:
    move.w #64,(a4)
    move.l RNGFX,d0
    jsr generate
    move.l d0,d3
    swap d3
    andi.w #127,d3
    subi.w #7,d3
    cmpi.w #1,MG_CONTINUE
    beq round_x
    addi.w #204,d3

round_x:
    move.w d3,2(a4)
    jsr generate
    move.l d0,d3
    swap d3
    andi.w #127,d3
    addi.w #57,d3
    move.w d3,4(a4)
    move.w SESSION,d5
    jsr assign_pair
    tst.w MG_SHOT
    beq round_colors
    cmp.w d7,d1
    bcc round_previous
    addq.w #2,d6
    bra round_colors

round_previous:
    jsr generate
    jsr generate

round_colors:
    move.l d0,SO_RANDOM
    moveq #0,d4
    lea firecrackers_win,a0
    jsr pair_with_level
    move.w d4,6(a4)
    move.l SO_RANDOM,d0
    rts

round_solo_next:
    bsr round_switch
    subq.w #1,SESSION
    move.w MG_CONTINUE,MG_FIRST
    move.b MG_CONTINUE+1,REGISTERED
    tst.b CABINET
    beq round_without_bios
    cmpi.w #1,MG_CONTINUE
    bne round_remaining_right
    clr.b IN_GAME+1
    bra round_without_bios

round_remaining_right:
    clr.b IN_GAME

round_without_bios:
    move.w #240,MG_WAITING
    clr.w MG_SHOWN
    move.w #1,MG_RESUME
    move.b #1,PLAYERS
    clr.b FINISH
    move.l RNGFX,d0
    jsr generate
    move.l d0,-(a7)
    moveq #0,d7
    move.w MG_SEED,d7

round_choice:
    move.l d7,d0
    jsr generate
    move.l d0,d7
    jsr index
    cmpi.w #3,d0
    beq round_choice
    cmpi.w #4,d0
    beq round_choice
    cmpi.w #7,d0
    beq round_choice
    move.l d7,$10013c
    jsr preparation
    move.l (a7)+,RNGFX
    rts

round_plan_solo:
    move.w #1,INC
    lea DATA,a1
    move.w #$8200+BLOCKS1,ADDR
    move.w #PROJ1-BLOCKS1-1,d1
    moveq #0,d0

round_empty:
    move.w d0,(a1)
    dbra d1,round_empty
    move.w #$8000+BACKDROP,ADDR
    move.w #BLOCKS2+41-BACKDROP-1,d1
    move.w #$0fff,d0

round_restore_local:
    move.w d0,(a1)
    dbra d1,round_restore_local
    lea PAL1,a0
    lea $400200,a2
    lea PAL1+4480,a3
    moveq #64,d6
    moveq #6,d7

round_slice:
    move.l a0,a4
    move.l a2,a5
    move.l a3,a6
    move.w d6,d1
    moveq #19,d2

round_top:
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.w d1,ADDR
    move.w (a6)+,(a1)
    move.w (a6)+,(a1)
    move.w (a6)+,(a1)
    move.w (a6)+,(a1)
    adda.w #192,a4
    adda.w #192,a5
    adda.w #48,a6
    addi.w #64,d1
    dbra d2,round_top
    cmpi.w #6,d7
    bne round_slice_continue
    lea J1,a5
    jsr badge
    lea J1,a5
    jsr hud
    move.w #1,INC
    lea DATA,a1
    lea PAL1,a0
    lea $400200,a2
    lea PAL1+4480,a3
    moveq #64,d6
    moveq #6,d7

round_slice_continue:
    adda.w #32,a0
    adda.w #32,a2
    addq.l #8,a3
    addq.w #4,d6
    dbra d7,round_slice
    clr.l $100150
    move.w FRAME+2,ORIGIN_INVITE
    addi.w #24,ORIGIN_INVITE
    jsr place_timer
    move.w #32,INC
    rts

round_intensity:
    move.w #2,$2ffff0
    lea MG_CURVE,a0
    moveq #0,d1
    move.b (a0,d0.w),d1
    lsl.w #8,d1
    lea MG_LIGHTS,a1
    adda.w d1,a1
    lea MG_LUT,a0
    move.w #MG_COUNT_INDEX-1,d7
    moveq #0,d0

round_tints:
    lea $400000,a2
    adda.w (a0)+,a2
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    move.b (a0)+,d0
    move.w (a1,d0.w),(a2)+
    dbra d7,round_tints
    rts

round_setup:
    tst.w MG_JOIN
    beq round_challenge_direct
    jsr sliding_background
    bra round_challenge_bare

round_challenge_direct:
    lea $101000,a6
    move.l a6,a5
    move.w #$7046,d7
    jsr refresh_moving
    jsr sliding_solo

round_challenge_bare:
    lea COUNTIN,a3
    move.w #PROJ1,d5
    jsr switch_plan
    move.w #PROJ2,d5
    jsr switch_plan
    move.w #1,INC
    lea MG_BACKGROUND_BARE,a0
    lea $400000+130*32,a2
    moveq #71,d0

round_hidden_a:
    move.l (a0)+,(a2)+
    dbra d0,round_hidden_a
    adda.w #32,a2
    moveq #119,d0

round_hidden_b:
    move.l (a0)+,(a2)+
    dbra d0,round_hidden_b
    lea MG_ADDRESSES_BARE,a0
    move.w #MG_BARE,d6
    moveq #5,d5

round_hidden_col:
    move.w (a0)+,d1
    move.w d1,ADDR
    move.w d6,(a1)
    move.w (a0)+,(a1)
    addq.w #1,d6
    addi.w #10,d1
    move.w d1,ADDR
    moveq #6,d0

round_hidden_tile:
    move.w d6,(a1)
    move.w (a0)+,(a1)
    addq.w #1,d6
    dbra d0,round_hidden_tile
    dbra d5,round_hidden_col
    lea MG_TONE_LETTERS,a0
    lea $400000+127*32,a2
    moveq #23,d0

round_hidden_letters:
    move.l (a0)+,(a2)+
    dbra d0,round_hidden_letters
    move.w #66,ADDR
    move.w d6,(a1)
    move.w #127*256+16,(a1)
    addq.w #1,d6
    move.w #130,ADDR
    move.w d6,(a1)
    move.w #128*256+16,(a1)
    addq.w #1,d6
    move.w #962,ADDR
    move.w d6,(a1)
    move.w #129*256+16,(a1)
    rts
