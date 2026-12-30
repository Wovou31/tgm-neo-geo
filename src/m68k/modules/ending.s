; Ending state machine, milestones and staff roll.

; @timing fixed
    bra end_step
    bra end_play
    bra end_frame
    bra end_firework
    bra restore_fix
; @timing relax

end_step:
    move.w 56(a5),d1
    cmp.w SO_GRADE,d1
    bls end_step_level
    cmpi.l #126000,PTS(a5)
    bcs end_date_grade
    move.w #17,SO_GRADE
    move.w #3,PAUSE_S9
    bra end_step_level

end_date_grade:
    bsr end_clock
    move.l d0,END_TIME
    move.w LV(a5),d0

end_step_level:
    cmpi.w #999,d0
    bcc end_level
    move.w d0,d1
    sub.w COUNT(a5),d1
    cmpi.w #300,d0
    bcs end_step_ok
    cmpi.w #300,d1
    bcc end_step_five
    cmpi.w #8,56(a5)
    bcs end_step_ok
    bsr end_clock
    cmpi.l #15300,d0
    bhi end_step_ok
    ori.w #1,END_CONDITIONS
    rts

end_step_five:
    cmpi.w #500,d0
    bcs end_step_ok
    cmpi.w #500,d1
    bcc end_step_ok
    cmpi.w #12,56(a5)
    bcs end_step_ok
    bsr end_clock
    cmpi.l #27000,d0
    bhi end_step_ok
    ori.w #2,END_CONDITIONS

end_step_ok:
    rts

end_clock:
    move.w MINUTES,d0
    mulu #60,d0
    add.w SECONDS,d0
    mulu #60,d0
    moveq #0,d1
    move.w FRAC,d1
    add.l d1,d0
    addq.l #2,d0
    rts

end_level:
    move.w #1,END_AGE
    jsr time
    jsr time
    bsr end_clock
    subq.l #2,d0
    cmpi.l #48599,d0
    bhi end_step_ok
    cmpi.w #3,END_CONDITIONS
    bne end_step_ok
    cmpi.w #17,56(a5)
    bcs end_step_ok
    cmpi.l #126000,PTS(a5)
    bcs end_step_ok
    move.l d0,END_TIME
    move.w #18,56(a5)
    move.w #1,END_GM
    rts

end_play:
    move.w END_AGE,d0
    addq.w #1,END_AGE
    tst.b FINISH
    beq end_progress
    cmpi.w #105,d0
    bcs end_gray
    beq end_defeat
    cmpi.w #106,d0
    bne end_result
    move.w #114,PH(a5)
    bra end_continue

end_defeat:
    bsr end_gray
    move.w #1,END_COUNTDOWN
    bsr find_ranks
    bra end_continue

end_progress:
    tst.w END_COUNTDOWN
    bne end_result
    move.w #662,d1
    tst.w END_GM
    beq end_case_simple
    move.w #2968,d1
    bra end_pick

end_case_simple:
    cmpi.w #61,d0
    bcs end_piece
    cmp.w d1,d0
    bcs end_continue

end_pick:
    cmp.w d1,d0
    bcs end_piece
    bhi end_last
    moveq #111,d2
    tst.w END_GM
    beq end_sweep
    cmpi.w #110,PH(a5)
    bcc end_sweep
    subq.w #1,d2

end_sweep:
    clr.w COUNT(a5)
    move.w d2,PH(a5)
    clr.w CHECK(a5)
    bra end_gray

end_last:
    sub.w d1,d0
    cmpi.w #105,d0
    bcs end_gray
    move.w #113,PH(a5)
    move.w #400,WAIT(a5)
    cmpi.w #105,d0
    bne end_continue
    move.w #1,END_COUNTDOWN
    move.w #114,PH(a5)
    bsr find_ranks
    bra end_continue

end_piece:
    cmpi.w #110,PH(a5)
    bcc end_gray
    jsr logic
    tst.b FINISH
    beq end_continue
    clr.b FINISH
    tst.b SO_TOP
    beq end_continue
    clr.b SO_TOP
    moveq #5,d0
    jsr sound
    bra end_continue

end_gray:
    cmpi.w #20,COUNT(a5)
    bcs end_gray_local
    cmpi.w #111,PH(a5)
    bne end_gray_local
    move.w #112,PH(a5)
    move.w #4,CHECK(a5)
    move.w #21,WAIT(a5)
    bra end_continue

end_gray_local:
    cmpi.w #113,PH(a5)
    bcc end_continue
    jsr gray
    cmpi.w #21,WAIT(a5)
    bne end_rank_cleared
    cmpi.w #111,PH(a5)
    bne end_continue
    move.w #113,PH(a5)
    move.w #400,WAIT(a5)
    bra end_continue

end_rank_cleared:
    move.w COUNT(a5),WAIT(a5)
    cmpi.w #111,PH(a5)
    bne end_continue
    addq.w #1,WAIT(a5)
    cmpi.w #21,WAIT(a5)
    bne end_continue
    move.w #20,WAIT(a5)

end_continue:
    moveq #0,d0
    rts

end_result:
    bsr input_name
    addq.w #1,END_COUNTDOWN
    cmpi.w #1923,END_COUNTDOWN
    bcs end_continue
    move.w #116,PH(a5)
    move.w #2163,d0
    sub.w END_COUNTDOWN,d0
    move.w d0,WAIT(a5)
    cmpi.w #2164,END_COUNTDOWN
    bcs end_continue
    moveq #-1,d0
    rts

end_frame:
    move.w #1,INC
    lea DATA,a1
    cmpi.w #110,PH(a6)
    bcs end_next
    move.w #$8200+BLOCKS1+20,ADDR
    moveq #0,d0
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)

end_next:
    tst.b FINISH
    beq end_presentation
    cmpi.w #106,END_AGE
    bls end_stride_team
    bra end_results

end_presentation:
    tst.w END_GM
    beq end_excellent
    bsr end_team
    bra end_results

end_excellent:
    bsr excellent

end_results:
    bsr end_table

end_stride_team:
    move.w #32,INC
    rts

end_team:
    move.w END_AGE,d0
    cmpi.w #2970,d0
    bhi end_team_ok
    beq end_hide_team
    cmpi.w #1,d0
    bne end_team_ready
    bsr end_edges

end_team_ready:
    moveq #0,d0
    move.w END_AGE,d0
    divu #3,d0
    cmpi.w #858,d0
    bls end_scroll
    move.w #858,d0

end_scroll:
    cmp.w END_SERIES,d0
    beq end_logo
    move.w d0,END_SERIES
    lea END_OUTPUT,a0
    move.w d0,d4
    lsr.w #3,d4
    move.w #(496-16)*128+1,d3
    btst d0,(a0,d4.w)
    beq end_cut_ready
    addq.w #1,d3

end_cut_ready:
    move.w #2,INC
    move.w #$8200+BACKDROP+5,ADDR
    move.w d3,(a1)
    move.w d3,(a1)
    move.w d3,(a1)
    move.w d3,(a1)
    move.w d3,(a1)
    move.w d3,(a1)
    move.w #1,INC
    addi.w #29,d0
    move.w d0,d4
    andi.w #15,d4
    lsr.w #4,d0
    mulu #34,d0
    lea END_LINES,a0
    adda.w d0,a0
    move.w d4,d3
    addi.w #503-38,d3
    lsl.w #7,d3
    moveq #11,d5
    cmpi.w #14,d4
    bcs end_window
    addq.w #1,d5

end_window:
    add.w d5,d3
    move.w #$8200+BACKDROP,ADDR
    move.w d3,(a1)
    move.w d3,(a1)
    move.w d3,(a1)
    move.w d3,(a1)
    move.w d3,(a1)
    moveq #38,d0
    sub.w d4,d0
    add.w d0,d0
    lea END_FADE,a4
    adda.w d0,a4
    lea $400000+174*32,a3
    move.w #174*256,d1
    move.w #BACKDROP*64,d2
    move.w #64,INC
    subq.w #1,d5

end_text:
    move.w (a0)+,d3
    move.w (a0)+,d7
    add.w d1,d7
    move.w d2,ADDR
    move.w d3,(a1)
    addq.w #1,d3
    move.w d3,(a1)
    addq.w #1,d3
    move.w d3,(a1)
    addq.w #1,d3
    move.w d3,(a1)
    addq.w #1,d3
    move.w d3,(a1)
    addq.w #1,d2
    move.w d2,ADDR
    move.w d7,(a1)
    move.w d7,(a1)
    move.w d7,(a1)
    move.w d7,(a1)
    move.w d7,(a1)
    addq.w #1,d2
    addq.l #2,a3
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    move.w (a0)+,d0
    move.w (a4,d0.w),(a3)+
    adda.w #32,a4
    addi.w #256,d1
    dbra d5,end_text
    move.w #1,INC

end_logo:
    cmpi.w #858,END_SERIES
    bne end_team_ok
    move.w END_AGE,d2
    move.w #$6ff0,d3
    cmpi.w #2576,d2
    bcs end_logo_color
    cmpi.w #2874,d2
    bcc end_logo_full
    btst #2,d2
    bne end_logo_color
    move.w #$20f0,d3
    bra end_logo_color

end_logo_full:
    cmpi.w #2917,d2
    bcs end_logo_color
    subi.w #2917,d2
    lsr.w #1,d2
    add.w d2,d2
    lea tints_logo,a2
    move.w (a2,d2.w),d3

end_logo_color:
    lea $400000+178*32+2,a2
    moveq #46,d0

end_logo_gild:
    move.w d3,(a2)+
    dbra d0,end_logo_gild

end_team_ok:
    rts

tints_logo:
    dc.w $6ff0,$eee0,$8ee0,$edd0,$8dd0,$8cc0,$6bb0,$bb0,$eaa0
    dc.w $8aa0,$6880,$880,$8880,$6770,$e770,$e660,$6550,$550
    dc.w $6440,$6330,$e330,$6220,$220,$6110,$6000,$0,$0

end_hide_team:
    move.w #$8200+BACKDROP,ADDR
    moveq #16,d1
    moveq #0,d0

end_remove:
    move.w d0,(a1)
    dbra d1,end_remove
    rts

end_edges:
    move.w #$8400+BACKDROP,ADDR
    move.w #120*128,d0
    moveq #4,d1

end_columns_x:
    move.w d0,(a1)
    addi.w #2048,d0
    dbra d1,end_columns_x
    move.w #112*128,d0
    moveq #5,d1

end_masks_x:
    move.w d0,(a1)
    move.w d0,(a1)
    addi.w #2048,d0
    dbra d1,end_masks_x
    move.w #$8200+BACKDROP+5,ADDR
    moveq #5,d1

end_masks_y:
    move.w #(496-16)*128+1,(a1)
    move.w #(496-192)*128+2,(a1)
    dbra d1,end_masks_y
    lea END_EDGES,a0
    lea END_MASKS,a2
    move.w #(BACKDROP+5)*64,d0
    moveq #5,d1

end_mask:
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a2)+,(a1)
    move.w (a2)+,(a1)
    addi.w #64,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addi.w #64,d0
    dbra d1,end_mask
    rts
PLACE = $1001f0
OF_DAY = $1001f2
REPEAT = $1001f4
DIRECTION_NAME = $1001f6
CHOICE_NAME = $1001f8
LAST = $1001fa
TITLES_END = END_GRADE+60
PLACES_END = TITLES_END+50
TIME_END = PLACES_END+20
LETTERS_END = TIME_END+11
LOST_END = LETTERS_END+48
EXCELLENT_END = LOST_END+5
TEXT_END = EXCELLENT_END+5
LIST_END = PROJ2+64

find_ranks:
    jsr op_rank
    bne outside_ranking
    bsr determine_place
    move.w d0,PLACE
    jsr op_today
    bsr determine_place
    move.w d0,OF_DAY
    clr.l REPEAT
    clr.l CHOICE_NAME
    clr.w END_MENU
    move.l #$00ffffff,END_INITIALS
    or.w PLACE,d0
    bne rank_ready

outside_ranking:
    clr.l PLACE
    move.w #1922,END_COUNTDOWN
    clr.w SO_CLICK

rank_ready:
    rts

determine_place:
    move.w 56(a5),d1
    move.l END_TIME,d2
    moveq #1,d0

rank_next:
    cmp.w (a0),d1
    bhi rank_found
    bcs rank_plus_bottom
    cmp.l 2(a0),d2
    bcs rank_found

rank_plus_bottom:
    adda.w #10,a0
    addq.w #1,d0
    cmpi.w #4,d0
    bcs rank_next
    moveq #0,d0

rank_found:
    rts

input_name:
    cmpi.w #1801,END_COUNTDOWN
    bcc rank_ready
    cmpi.w #1800,END_COUNTDOWN
    beq end_auto
    lea END_INITIALS,a0
    move.w END_MENU,d1
    move.w CHOICE_NAME,d2
    btst #5,NEW(a5)
    bne name_recoil
    btst #4,NEW(a5)
    bne name_approval
    move.b KEY(a5),d0
    andi.w #12,d0
    cmp.w DIRECTION_NAME,d0
    beq name_retry
    move.w d0,DIRECTION_NAME
    clr.w REPEAT
    bra name_direction

name_retry:
    tst.w d0
    beq name_output
    addq.w #1,REPEAT
    cmpi.w #30,REPEAT
    bcs name_output
    move.w #25,REPEAT

name_direction:
    cmpi.w #4,d0
    beq name_left
    cmpi.w #8,d0
    bne name_output
    addq.w #1,d2
    cmpi.w #48,d2
    bcs name_choice
    moveq #0,d2
    cmpi.w #3,d1
    bne name_choice
    moveq #46,d2
    bra name_choice

name_left:
    cmpi.w #3,d1
    bne name_free
    cmpi.w #46,d2
    bne name_free
    moveq #47,d2
    bra name_choice

name_free:
    subq.w #1,d2
    bcc name_choice
    moveq #47,d2

name_choice:
    tst.w d1
    bne name_place
    cmpi.w #47,d2
    bne name_place
    moveq #46,d2
    cmpi.w #4,d0
    beq name_place
    moveq #0,d2

name_place:
    move.w d2,CHOICE_NAME
    move.b d2,(a0,d1.w)

name_output:
    rts

name_approval:
    moveq #0,d0
    move.b (a0,d1.w),d0
    cmpi.w #46,d0
    beq name_done
    cmpi.w #47,d0
    beq name_recoil
    addq.w #1,d1
    move.w d1,END_MENU
    cmpi.w #3,d1
    bcs name_place
    moveq #46,d2
    bra name_place

name_recoil:
    tst.w d1
    beq name_output
    move.b #255,(a0,d1.w)
    subq.w #1,d1
    move.w d1,END_MENU
    rts

name_done:
    move.b #255,(a0,d1.w)
    tst.w d1
    bne accept_name
    bra name_default

end_auto:
    move.w END_MENU,d1
    beq name_default
    lea END_INITIALS,a0
    move.b #255,(a0,d1.w)
    bra accept_name

name_default:
    move.l #$00110aff,END_INITIALS

accept_name:
    move.w #1800,END_COUNTDOWN
    jsr op_named
    move.w PLACE,d0
    bsr insert_name
    lea RECORDS+30,a0
    move.w OF_DAY,d0
    bsr insert_name
    jmp seal_records

insert_name:
    tst.w d0
    beq name_output
    cmpi.w #3,d0
    beq third
    move.l 10(a0),20(a0)
    move.l 14(a0),24(a0)
    move.w 18(a0),28(a0)
    cmpi.w #2,d0
    beq second
    move.l (a0),10(a0)
    move.l 4(a0),14(a0)
    move.w 8(a0),18(a0)
    bra sort

third:
    adda.w #10,a0

second:
    adda.w #10,a0

sort:
    move.w 56(a5),(a0)
    move.l END_TIME,2(a0)
    move.l END_INITIALS,6(a0)
    cmpi.w #999,LV(a5)
    bne.s rank_registered
    move.b #$fe,9(a0)

rank_registered:
    rts

end_colors:
    lea END_PALETTE,a0
    lea $400000+218*32,a2
    moveq #31,d0

end_copy:
    move.l (a0)+,(a2)+
    dbra d0,end_copy
    rts

excellent:
    move.w END_AGE,d0
    cmpi.w #64,d0
    bcs name_output
    bne excellent_active
    bsr end_colors
    move.w #LIST_END+5,d1
    move.w #TEXT_END,d6
    move.w #219*256,d7
    move.w #(503-100)*128+1,d3
    moveq #3,d4

excellent_line:
    move.w #120*128,d2
    moveq #4,d5
    move.w d4,-(a7)
    moveq #0,d4
    jsr banner
    move.w (a7)+,d4
    subi.w #1280,d3
    cmpi.w #221*256,d7
    beq excellent_yellow
    addi.w #256,d7

excellent_yellow:
    dbra d4,excellent_line

excellent_active:
    move.w END_AGE,d0
    cmpi.w #664,d0
    beq remove_table
    bhi excellent_return
    btst #0,d0
    bne excellent_return
    move.w #218*256,d7
    btst #1,d0
    beq excellent_word
    move.w #11*256,d7

excellent_word:
    move.w #EXCELLENT_END,d6
    move.w #(503-80)*128+1,d3
    bra title_central

excellent_return:
    rts

remove_table:
    move.w #$8200+LIST_END,ADDR
    moveq #26,d0
    moveq #0,d1

remove_column:
    move.w d1,(a1)
    dbra d0,remove_column
    rts

title_central:
    move.w #LIST_END,d1
    move.w #120*128,d2
    moveq #0,d4
    moveq #4,d5
    jmp banner

end_table:
    move.w END_COUNTDOWN,d0
    cmpi.w #4,d0
    bcs excellent_return
    cmpi.w #1925,d0
    bcc word_game_over
    tst.l PLACE
    beq excellent_return
    cmpi.w #4,d0
    bne place_initials
    bsr end_colors
    move.w #LIST_END,d1
    move.w #120*128,d2
    move.w #(503-44)*128+10,d3
    moveq #9,d4
    moveq #4,d5
    move.w #TITLES_END,d6
    move.w #10*256,d7
    jsr banner
    move.w PLACE,d0
    move.w #(503-64)*128+1,d3
    bsr show_place
    move.w OF_DAY,d0
    move.w #(503-110)*128+1,d3
    bsr show_place
    move.l END_TIME,d0
    divu #3600,d0
    move.l d0,-(a7)
    andi.l #65535,d0
    move.w #124*128,d2
    move.w #(503-158)*128+1,d3
    bsr show_number
    bsr two_points
    move.l (a7)+,d0
    swap d0
    andi.l #65535,d0
    divu #60,d0
    move.l d0,-(a7)
    andi.l #65535,d0
    bsr show_number
    bsr two_points
    move.l (a7)+,d0
    swap d0
    mulu #100,d0
    divu #60,d0
    andi.l #65535,d0
    bsr show_number

place_initials:
    move.w #LIST_END+23,d1
    move.w #147*128,d2
    move.w #(503-185)*128+1,d3
    moveq #0,d4
    lea END_INITIALS,a0

initial_next:
    moveq #0,d6
    move.b (a0)+,d6
    cmpi.w #48,d6
    bcs letter_non_empty
    move.w #END_GRADE+4,d6
    bra color_name

letter_non_empty:
    addi.w #LETTERS_END,d6

color_name:
    move.w #11*256,d7
    move.w END_COUNTDOWN,d0
    cmpi.w #1805,d0
    bcc name_flash
    cmpi.w #1801,d0
    bcs letter_flashing
    move.w d1,d5
    subi.w #LIST_END+23,d5
    cmp.w END_MENU,d5
    bls letter_flashing
    move.w #END_GRADE+4,d6
    bra name_gold

letter_flashing:
    move.w d1,d5
    subi.w #LIST_END+23,d5
    cmp.w END_MENU,d5
    bne name_gold
    subq.w #1,d0
    btst #2,d0
    bne name_gold
    bra name_red

name_flash:
    btst #1,d0
    bne name_gold

name_red:
    move.w #218*256,d7

name_gold:
    moveq #0,d5
    jsr banner
    subi.w #512,d2
    cmpi.w #LIST_END+27,d1
    bcs initial_next
    rts

word_game_over:
    cmpi.w #1925,d0
    bne continue_game_over
    bsr remove_table
    bsr end_colors

continue_game_over:
    move.w #11*256,d7
    move.w END_COUNTDOWN,d0
    sub.w END_GM,d0
    btst #1,d0
    beq tint_game_over
    move.w #218*256,d7

tint_game_over:
    move.w #LOST_END,d6
    move.w #(503-114)*128+1,d3
    bra title_central

show_place:
    mulu #5,d0
    move.w d0,d6
    addi.w #PLACES_END,d6
    move.w #120*128,d2
    moveq #0,d4
    moveq #4,d5
    jmp banner

show_number:
    divu #10,d0
    move.l d0,-(a7)
    bsr digit_time
    move.l (a7)+,d0
    swap d0

digit_time:
    move.w d0,d6
    addi.w #TIME_END,d6
    moveq #0,d4
    moveq #0,d5
    jsr banner
    subi.w #768,d2
    rts

two_points:
    moveq #10,d0
    bsr digit_time
    subi.w #512,d2
    rts

end_firework:
    move.w #1,INC
    lea DATA,a1
    bsr clear_firework
    moveq #2,d5
    sub.w END_SHARD,d5
    bsr plot_volley
    move.w END_SHARD,d5
    bsr plot_volley
    move.w #32,INC
    tst.l END_ROCKETS
    bne volley_ok

restore_fix:
    clr.w END_ACTIVE
    lea BASEPAL+32,a0
    bsr volley_palette1
    lea BASEPAL+9*32,a0
    bsr volley_palette9
    lea BASEPAL+13*32,a0
    bsr volley_palette13
    lea BASEPAL+15*32,a0
    bra volley_palette15

clear_firework:
    move.w #$7100,ADDR
    moveq #0,d0
    moveq #23,d2

volley_clear:
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    dbra d2,volley_clear
    rts

plot_volley:
    lea END_ROCKETS,a2
    move.w (a2,d5.w),d3
    beq volley_ok
    subq.w #1,d3
    move.w d3,(a2,d5.w)
    beq volley_ok
    cmpi.w #60,d3
    bhi volley_ok
    bne volley_pose
    move.w #1,END_ACTIVE
    lea END_COLORS,a3
    move.w (a3,d5.w),d0
    add.w d0,d0
    lea END_PALETTE_FIRE+3456,a3
    move.w (a3,d0.w),d0
    lea END_PALETTE_FIRE,a0
    adda.w d0,a0
    bsr volley_palette1
    bsr volley_palette9
    bsr volley_palette13
    bsr volley_palette15

volley_pose:
    moveq #60,d0
    sub.w d3,d0
    add.w d0,d0
    lea END_ANIM_FIRE,a0
    bsr volley_strokes
    cmpi.w #664,END_AGE
    bcs volley_ok
    lea END_OUTPUT_FIRE,a0

volley_strokes:
    move.w (a0,d0.w),d1
    adda.w #120,a0
    adda.w d1,a0
    move.w (a0)+,d2
    beq volley_ok
    subq.w #1,d2

volley_place:
    move.w (a0)+,ADDR
    move.w (a0)+,(a1)
    dbra d2,volley_place

volley_ok:
    rts

volley_palette1:
    lea $400000+1*32,a2
    bra volley_copy

volley_palette9:
    lea $400000+9*32,a2
    bra volley_copy

volley_palette13:
    lea $400000+13*32,a2
    bra volley_copy

volley_palette15:
    lea $400000+15*32,a2
    bra volley_copy

volley_copy:
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    rts
