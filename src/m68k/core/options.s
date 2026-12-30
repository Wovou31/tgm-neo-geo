; Operator menu, backup RAM validation and configurable values.

OP_DIP = $10fd8a
OP_TAG = OP_SAVE+46
OP_SUM = OP_SAVE+50
OP_STORE = OP_SAVE+56
OP_SNAPSHOT = OP_SAVE+104
OP_DIP7_SAVED = OP_SAVE+114
OP_SOLOS = OP_SAVE+116
OP_DUELS = OP_SAVE+120
OP_TIME = OP_SAVE+124
OP_GMS = OP_SAVE+128
OP_SCORES = OP_SAVE+132
OP_ROW = OP_MENU+1
OP_DIR = OP_MENU+2
OP_DELAY = OP_MENU+3
OP_REARM = OP_MENU+4
OP_RESET = OP_MENU+5
OP_MIXED = OP_MENU+6
OP_FREE = OP_MENU+7
OP_LOCAL = OP_MENU+8
OP_DIP7 = OP_MENU+10
OP_DAS = $100b40
OP_LOCK = $100b42
OP_ARE = $100b44
OP_GRAV = $100b46
OP_UNRANK = $100b48
OP_WINS = $100b50
OP_REPEAT = $100b54
OP_DOUBLE = $100b58
OP_ROUND = $100b5a
OP_WORK = $100b60
OP_PREF = OP_DATA+$140
OP_TIMING = OP_DATA+$260
OP_RANGES = OP_DATA+$100
OP_NAMES = OP_DATA+$320
OP_LIST = OP_DATA+$1400
OP_SCREEN = OP_DATA+$1500

op_hash:
    lea OP_STORE,a0
    move.l #$4d565331,d0
    moveq #67,d1

op_hash_word:
    rol.l #3,d0
    add.w (a0)+,d0
    dbra d1,op_hash_word
    rts

op_write:
    lea $100000,a0
    lea OP_SAVE,a1
    moveq #22,d0

op_write_scores:
    move.w (a0)+,(a1)+
    dbra d0,op_write_scores
    move.l #$4f505331,OP_TAG
    bsr op_hash
    move.l d0,OP_SUM
    rts

op_new:
    lea OP_SAVE,a0
    moveq #47,d0

op_clear:
    clr.l (a0)+
    dbra d0,op_clear
    bra op_write

; Validate the saved settings before applying them to this session.
op_restore:
    lea OP_SAVE,a0
    lea $100000,a1
    moveq #22,d0

op_read_scores:
    move.w (a0)+,(a1)+
    dbra d0,op_read_scores
    bsr read_records
    cmpi.l #$4f505331,OP_TAG
    bne op_new
    bsr op_hash
    cmp.l OP_SUM,d0
    bne op_new
    rts

op_init:
    lea OP_CONF,a0
    move.w #83,d0

op_clear_work:
    clr.l (a0)+
    dbra d0,op_clear_work
    tst.b CABINET
    beq op_defaults
    tst.b $10fd82
    beq aes_options
    cmpi.b #1,OP_DIP+9
    bne op_read_bios
    lea OP_STORE,a0
    lea OP_CONF,a1
    bsr op_copy
    move.b DEMO_SAVED,DEMO_SHORT
    move.b OP_DIP7_SAVED,OP_WORK+4
    move.b OP_DIP7_SAVED,OP_DIP7

op_read_bios:
    lea OP_DIP,a0
    lea OP_SNAPSHOT,a1
    lea OP_CONF,a2
    lea OP_STORE,a3
    moveq #9,d1

op_dip_loop:
    move.b (a0)+,d0
    cmpi.w #1,d1
    beq op_dip_next
    cmp.b (a1),d0
    beq op_dip_unchanged
    move.b d0,(a1)
    move.b d0,(a3)
    tst.w d1
    beq op_dip_set
    move.b #5,OP_STORE+10
    move.b #5,CFG_PROFILE
    bra op_dip_set

op_dip_unchanged:
    tst.b OP_DIP+9
    beq op_dip_set
    cmpi.w #0,d1
    bne op_dip_next

op_dip_set:
    move.b d0,(a2)

op_dip_next:
    addq.l #1,a1
    addq.l #1,a3
    addq.l #1,a2
    dbra d1,op_dip_loop
    bsr op_hash
    move.l d0,OP_SUM
    btst #6,WATCH
    bne op_defaults
    move.b #1,OP_FREE

; Use the built-in operator defaults when no valid setup is available.
op_defaults:
    lea OP_CONF,a0
    lea OP_RANGES,a1
    moveq #47,d1

op_bounds:
    move.b (a0),d0
    cmp.b (a1)+,d0
    bcs op_valid
    clr.b (a0)

op_valid:
    addq.l #1,a0
    dbra d1,op_bounds
    lea OP_TIMING,a0
    moveq #0,d0
    moveq #0,d1
    move.b CFG_DAS,d0
    move.b (a0,d0.w),d1
    move.w d1,OP_DAS
    addq.l #8,a0
    move.b CFG_LOCK,d0
    move.b (a0,d0.w),d1
    move.w d1,OP_LOCK
    addq.l #8,a0
    move.b CFG_ARE,d0
    move.b (a0,d0.w),d1
    move.w d1,OP_ARE
    addq.l #8,a0
    move.b CFG_GRAV,d0
    move.b (a0,d0.w),d1
    move.w d1,OP_GRAV
    cmpi.w #20,d1
    bne op_flags
    move.b #1,TWENTY

op_flags:
    move.b CFG_LEVEL,d0
    or.b CFG_GHOST,d0
    or.b CFG_DAS,d0
    or.b CFG_ARR,d0
    or.b CFG_LOCK,d0
    or.b CFG_ARE,d0
    or.b CFG_BIG,d0
    or.b CFG_HIDE,d0
    or.b CFG_GREY,d0
    or.b CFG_TRAIN,d0
    bne op_unranked
    tst.b CFG_GRAV
    beq op_ready
    cmpi.b #4,CFG_GRAV
    beq op_ready

op_unranked:
    move.w #1,OP_UNRANK

op_ready:
    rts

op_copy:
    moveq #11,d0

op_copy_next:
    move.l (a0)+,(a1)+
    dbra d0,op_copy_next
    rts

op_coin:
    moveq #0,d0
    tst.b $10fd82
    beq op_ready
    btst #6,WATCH
    bne op_paid
    moveq #0,d0
    rts

op_paid:
    jmp read_balance

op_shortcut:
    cmpi.b #1,CFG_EXTRA
    bne op_ready
    btst #4,JOY1
    bne op_ready
    btst #0,START
    rts

op_input:
    clr.b OP_FREE
    btst #6,WATCH
    bne op_input_mix
    move.b #1,OP_FREE

op_input_mix:
    tst.b OP_MIXED
    bne op_input_ready
    move.b #1,OP_MIXED
    move.b CFG_MUSIC,d0
    or.b CFG_FX,d0
    or.b CFG_VOICE,d0
    or.b CFG_MONO,d0
    beq op_input_ready
    bsr op_mix

op_input_ready:
    tst.b OP_MENU
    bne op_menu_input
    bsr op_shortcut
    bne op_no_menu
    move.b #1,OP_REARM
    move.b #1,OP_MENU
    clr.b OP_ROW
    clr.b OP_RESET
    clr.l OP_WORK
    moveq #4,d0
    jsr sound
    move.w #1,INC
    move.w #$8200,ADDR
    move.w #379,d1

op_hide_sprites:
    move.w #0,DATA
    dbra d1,op_hide_sprites
    lea OP_DATA,a0
    lea $400000,a1
    moveq #63,d0

op_palette:
    move.l (a0)+,(a1)+
    dbra d0,op_palette
    bra op_page

op_no_menu:
    jmp menu

op_menu_input:
    moveq #0,d0
    tst.b OP_REARM
    beq op_keys
    btst #4,NOW
    bne op_ready
    btst #0,NOW+2
    bne op_ready
    clr.b OP_REARM

op_keys:
    move.b NOW,d0
    andi.b #15,d0
    beq op_no_repeat
    cmp.b OP_DIR,d0
    bne op_first
    subq.b #1,OP_DELAY
    bne op_commands
    move.b #5,OP_DELAY
    or.b EDGE,d0
    move.b d0,EDGE
    bra op_commands

op_first:
    move.b d0,OP_DIR
    move.b #19,OP_DELAY
    bra op_commands

op_no_repeat:
    clr.b OP_DIR

op_commands:
    tst.b EDGE
    beq op_ready
    bsr op_locate
    btst #7,EDGE
    bne op_save_exit
    btst #5,EDGE
    bne op_back
    btst #0,EDGE
    bne op_up
    btst #1,EDGE
    bne op_down
    cmpi.w #100,d4
    bcc op_link
    cmpi.w #50,d4
    bne op_not_delete
    btst #4,EDGE
    beq op_alter
    tst.b (a2)
    beq op_back
    move.b #1,OP_RESET
    clr.b (a2)
    bra op_back

op_not_delete:
    cmpi.w #48,d4
    bcs op_alter
    cmpi.w #50,d4
    bcc op_alter
    btst #4,EDGE
    bne op_audition

op_alter:
    moveq #0,d2
    move.b (a2),d2
    btst #6,EDGE
    bne op_reset_value
    btst #2,EDGE
    bne op_sub_value
    cmpi.w #30,d4
    bcs op_plus
    cmpi.w #48,d4
    bcc op_plus
    btst #4,EDGE
    beq op_plus
    cmpi.w #1,d2
    beq op_reset_value
    moveq #1,d2
    bra op_commit

op_plus:
    addq.w #1,d2
    cmp.w d5,d2
    bcs op_commit

op_reset_value:
    moveq #0,d2
    bra op_commit

op_sub_value:
    tst.w d2
    bne op_dec
    move.w d5,d2

op_dec:
    subq.w #1,d2

op_commit:
    move.b d2,(a2)
    cmpi.w #52,d4
    beq op_configured
    cmpi.w #48,d4
    bcc op_page
    cmpi.w #10,d4
    beq op_profile
    cmpi.w #30,d4
    bcs op_configured
    move.b #2,CFG_ITEMS

op_configured:
    move.b #5,CFG_PROFILE
    bra op_page

op_profile:
    cmpi.w #5,d2
    beq op_page
    lea OP_PREF,a0
    mulu #48,d2
    adda.w d2,a0
    lea OP_CONF,a1
    bsr op_copy
    move.b #1,CFG_EXTRA
    clr.b OP_WORK+4
    cmpi.b #2,CFG_PROFILE
    bne op_page
    move.b #1,OP_WORK+4
    bra op_page

op_link:
    btst #4,EDGE
    beq op_ready
    cmpi.w #120,d4
    beq op_silence
    subi.w #100,d4
    move.b d4,OP_MENU
    clr.b OP_ROW
    clr.b OP_WORK+2
    bra op_page

op_back:
    tst.b $10fd82
    bne op_back_mvs
    move.b AES_DIRECT,d0
    beq op_back_mvs
    cmp.b OP_MENU,d0
    beq op_cancel

op_back_mvs:
    cmpi.b #1,OP_MENU
    beq op_cancel
    move.b OP_MENU,d1
    subq.b #1,d1
    cmpi.b #10,d1
    bne op_to_main
    move.b #9,OP_MENU
    clr.b OP_ROW
    bra op_page

op_to_main:
    move.b d1,OP_ROW
    move.b #1,OP_MENU
    moveq #4,d0
    jsr sound
    bra op_page

op_up:
    tst.b OP_ROW
    bne op_previous
    move.b (a0),OP_ROW

op_previous:
    subq.b #1,OP_ROW
    bra op_page

op_down:
    addq.b #1,OP_ROW
    move.b OP_ROW,d0
    cmp.b (a0),d0
    bcs op_page
    clr.b OP_ROW
    bra op_page

op_save_exit:
    cmpi.b #11,OP_MENU
    beq op_ready
    move.b DEMO_SHORT,DEMO_SAVED
    move.b OP_WORK+4,OP_DIP7_SAVED
    lea OP_CONF,a0
    lea OP_STORE,a1
    bsr op_copy
    tst.b $10fd82
    beq op_saved
    lea OP_DIP,a0
    lea OP_SNAPSHOT,a1
    moveq #9,d0

op_copy_soft:
    move.b (a0)+,(a1)+
    dbra d0,op_copy_soft

op_saved:
    tst.b OP_RESET
    beq op_save_complete
    bsr first_records
    lea OP_SCORES,a0
    moveq #14,d0

op_erase:
    clr.w (a0)+
    dbra d0,op_erase

op_save_complete:
    tst.b $10fd82
    beq aes_saved

op_cancel:
    moveq #4,d0
    jsr sound
    tst.b $10fd82
    beq aes_cancel
    jmp return_bios

op_silence:
    moveq #4,d0
    jmp sound

op_audition:
    bsr op_silence
    bsr op_mix
    moveq #16,d0
    cmpi.w #48,d4
    bne op_play_test
    moveq #64,d0

op_play_test:
    add.b (a2),d0
    jmp sound

op_mix:
    moveq #0,d0
    move.b CFG_MUSIC,d0
    ori.b #128,d0
    jsr sound
    move.b CFG_FX,d0
    ori.b #136,d0
    jsr sound
    move.b CFG_VOICE,d0
    ori.b #144,d0
    jsr sound
    move.b CFG_MONO,d0
    ori.b #152,d0
    jmp sound

op_locate:
    moveq #0,d6
    move.b OP_MENU,d6
    subq.w #1,d6
    lsl.w #4,d6
    lea OP_LIST,a0
    tst.b $10fd82
    bne op_located
    lea AES_LIST,a0

op_located:
    adda.w d6,a0
    moveq #0,d7
    move.b OP_ROW,d7

op_field:
    lea 1(a0),a1
    moveq #0,d4
    move.b (a1,d7.w),d4
    cmpi.w #100,d4
    bcc op_ready
    lea OP_RANGES,a2
    moveq #0,d5
    move.b (a2,d4.w),d5
    lea OP_CONF,a2
    cmpi.w #48,d4
    bcs op_conf
    lea OP_WORK-48,a2

op_conf:
    adda.w d4,a2
    rts

op_page:
    tst.b $10fd82
    beq aes_page
    bsr op_locate
    move.w d6,d1
    mulu #140,d1
    addi.l #OP_SCREEN,d1
    move.l d1,a3
    move.w #32,INC
    move.w #$7002,d0
    moveq #27,d2
    lea DATA,a4

op_screen_row:
    move.w d0,ADDR
    moveq #39,d1

op_screen_col:
    move.w (a3)+,(a4)
    dbra d1,op_screen_col
    addq.w #1,d0
    dbra d2,op_screen_row
    moveq #0,d7

op_each:
    bsr op_field
    move.w d7,d0
    add.w d0,d0
    addi.w #$7002+4+2*32,d0
    cmp.b OP_ROW,d7
    bne op_ordinary
    move.w d0,ADDR
    move.w #$2082,(a4)
    move.w #$3120,(a4)
    move.l a3,a1
    adda.w #-2240+4*40*2+8,a1
    move.w d7,d1
    mulu #160,d1
    adda.w d1,a1
    moveq #18,d3

op_focus:
    move.w (a1)+,d1
    ori.w #$3000,d1
    move.w d1,(a4)
    dbra d3,op_focus
    move.w #$4100,d3
    bra op_value

op_ordinary:
    move.w #$1100,d3

op_value:
    cmpi.w #100,d4
    bcc op_more
    addi.w #21*32,d0
    move.w d0,ADDR
    lea OP_NAMES,a1
    add.w d4,d4
    move.w (a1,d4.w),d1
    lea OP_DATA,a1
    adda.w d1,a1
    moveq #0,d1
    move.b (a2),d1
    mulu #12,d1
    adda.w d1,a1
    moveq #11,d2
    bsr op_words

op_more:
    addq.w #1,d7
    cmp.b (a0),d7
    bcs op_each
    bra op_details

op_words:
    moveq #0,d1
    move.b (a1)+,d1
    add.w d3,d1
    move.w d1,(a4)
    dbra d2,op_words
    rts
OP_DEFEAT = $100b84
OP_TOTAL = $100b90

op_before_join:
    tst.b CFG_MODE
    beq op_ready
    cmpi.b #1,PLAYERS
    bne op_ready
    lea J1,a0
    lea $100c00,a1
    move.w #255,d0

op_keep_loop:
    move.l (a0)+,(a1)+
    dbra d0,op_keep_loop
    move.w MG_FIRST,OP_LOCAL
    rts

op_start:
    clr.l OP_REPEAT
    clr.l OP_DEFEAT
    clr.w OP_DOUBLE
    tst.b CFG_BIG
    beq op_select_level
    move.w #$250,J1+RESERVED
    move.w #$250,J2+RESERVED

op_select_level:
    moveq #0,d0
    move.b CFG_LEVEL,d0
    mulu #100,d0
    move.w d0,J1+LV
    move.w d0,J2+LV
    cmpi.b #2,PLAYERS
    beq op_enter_duel
    addq.l #1,OP_SOLOS
    clr.w OP_ROUND
    rts

op_enter_duel:
    bsr op_independent
    bra op_same

op_independent:
    tst.b CFG_SEQ
    beq op_independent_end
    move.l a3,-(a7)
    move.l a3,d7

op_draw_first:
    move.l d7,d0
    jsr generate
    move.l d0,d7
    jsr index
    cmp.w J1+NX,d0
    beq op_draw_first
    cmpi.w #3,d0
    beq op_draw_first
    cmpi.w #4,d0
    beq op_draw_first
    cmpi.w #7,d0
    beq op_draw_first
    move.w d0,J2+NX
    move.b d0,J2+52
    move.l d7,J2+SEQ
    move.l (a7)+,a3

op_independent_end:
    rts

op_same:
    tst.w OP_ROUND
    bne op_next_round
    clr.l OP_WINS
    addq.l #1,OP_DUELS

op_next_round:
    clr.w OP_ROUND
    tst.b CFG_MODE
    beq op_handicap
    move.w #1,OP_DOUBLE
    tst.w OP_LOCAL
    beq op_same_end
    lea J1,a1
    cmpi.w #1,OP_LOCAL
    beq op_restore_solo
    lea J2,a1

op_restore_solo:
    lea $100c00,a0
    move.w #255,d0

op_restore_loop:
    move.l (a0)+,(a1)+
    dbra d0,op_restore_loop
    move.l #J2,J1+FOE
    move.l #J1,J2+FOE
    clr.w OP_LOCAL
    clr.l OP_DEFEAT

op_same_end:
    rts

op_handicap:
    moveq #0,d0
    move.b CFG_H1,d0
    lea J1,a0
    bsr op_fill
    moveq #0,d0
    move.b CFG_H2,d0
    lea J2,a0

op_fill:
    tst.w d0
    beq op_same_end
    add.w d0,d0
    lea ROW+34(a0),a1
    moveq #4,d1

op_fill_one:
    moveq #1,d2

op_fill_cell:
    move.w #$1001,(a1)
    cmp.w d1,d2
    bne op_filled
    clr.w (a1)

op_filled:
    addq.l #2,a1
    addq.w #1,d2
    cmpi.w #11,d2
    bcs op_fill_cell
    adda.w #12,a1
    eori.w #3,d1
    subq.w #1,d0
    bne op_fill_one
    rts

op_giant:
    tst.b CFG_BIG
    beq op_same_end
    move.w #$250,SPECIAL(a5)
    move.w #$250,RESERVED(a5)
    rts

op_arr:
    lea OP_REPEAT,a0
    cmpi.l #J1,FOE(a5)
    bne op_horizontal
    addq.l #2,a0

op_horizontal:
    move.w DAS(a5),d3
    cmp.w OP_DAS,d3
    bcc op_held
    clr.w (a0)
    tst.w d3
    rts

op_held:
    tst.w (a0)
    beq op_first_step
    subq.w #1,(a0)
    moveq #1,d3
    rts

op_first_step:
    moveq #0,d3
    move.b CFG_ARR,d3
    move.w d3,(a0)
    moveq #0,d3
    rts

op_level_limit:
    cmpi.b #2,PLAYERS
    bne op_same_end
    tst.w OP_DOUBLE
    bne op_same_end
    tst.b CFG_LEVEL
    bne op_same_end
    cmpi.w #200,LV(a5)
    bcs op_same_end
    move.w #199,LV(a5)
    rts

op_video:
    cmpi.w #110,PH(a5)
    bcc op_same_end
    tst.w END_AGE
    bne op_same_end
    lea ROW+34(a5),a0
    moveq #19,d0
    tst.b CFG_HIDE
    beq op_grey_row

op_invisible:
    clr.l (a0)+
    clr.l (a0)+
    clr.l (a0)+
    clr.l (a0)+
    clr.l (a0)+
    adda.w #12,a0
    dbra d0,op_invisible
    rts

op_grey_row:
    moveq #9,d1

op_grey_block:
    move.w (a0),d2
    beq op_skip_color
    andi.w #$0ff0,d2
    bne op_skip_color
    move.w #$1001,(a0)

op_skip_color:
    addq.l #2,a0
    dbra d1,op_grey_block
    adda.w #12,a0
    dbra d0,op_grey_row
    rts

op_begin_training:
    tst.b FINISH
    bne op_not_training
    tst.w END_AGE
    bne op_not_training
    tst.w COUNTIN
    bne op_not_training
    move.b EDGE,d0
    or.b EDGE+1,d0
    btst #7,d0
    beq op_not_training
    clr.w MG_RESUME
    clr.w MG_JOIN
    jsr preparation
    jmp next_local

op_not_training:
    jmp continue_countdown

op_double_check:
    clr.b FINISH
    lea J1,a0
    bsr op_terminal
    beq op_continue_double
    lea J2,a0
    bsr op_terminal
    beq op_continue_double
    tst.w OP_DEFEAT
    bne op_over_double
    move.w #121,OP_DEFEAT

op_over_double:
    subq.w #1,OP_DEFEAT
    rts

op_continue_double:
    moveq #1,d0
    rts

op_terminal:
    cmpi.w #999,LV(a0)
    bcs op_test_over
    move.w #110,PH(a0)

op_test_over:
    moveq #0,d0
    cmpi.w #110,PH(a0)
    bcs op_still_alive
    moveq #1,d0

op_still_alive:
    tst.w d0
    rts

op_practice_display:
    move.w #32,INC
    lea J1,a0
    move.w #$7002+16*32+11,d0
    bsr op_lv_hud
    lea J2,a0
    move.w #$7002+21*32+11,d0

op_lv_hud:
    move.w d0,ADDR
    moveq #0,d0
    move.w LV(a0),d0
    move.w #$1000,d3
    cmpi.w #110,PH(a0)
    bcs op_triple
    move.w #$1000+79,DATA
    move.w #$1000+85,DATA
    move.w #$1000+84,DATA
    rts

op_triple:
    divu #100,d0
    add.w d3,d0
    addi.w #48,d0
    move.w d0,DATA
    swap d0
    andi.l #65535,d0

op_pair:
    divu #10,d0
    add.w d3,d0
    addi.w #48,d0
    move.w d0,DATA
    swap d0
    add.w d3,d0
    addi.w #48,d0
    move.w d0,DATA
    rts

op_resolve:
    cmpi.w #301,SESSION
    bne op_defer
    tst.b CFG_ROUNDS
    beq op_last
    tst.w MG_TIE
    bne op_restart_round
    lea OP_WINS,a0
    cmpi.w #1,MG_CONTINUE
    beq op_won
    addq.l #2,a0

op_won:
    addq.w #1,(a0)
    moveq #0,d0
    move.b CFG_ROUNDS,d0
    cmp.w (a0),d0
    bcc op_restart_round

op_last:
    tst.b CFG_ROUNDS
    beq op_auto
    move.w #32,INC
    move.w #$7002+18*32+11,ADDR
    moveq #4,d0

op_clear_match:
    move.w #0,DATA
    dbra d0,op_clear_match

op_auto:
    tst.b $10fd82
    beq aes_rematch
    tst.b CFG_REPLAY
    beq op_defer
    btst #6,WATCH
    bne op_defer
    clr.l OP_WINS
    addq.l #1,OP_DUELS

op_restart_round:
    move.w #1,OP_ROUND
    clr.w RESTART
    clr.w SESSION
    clr.w MG_RESUME
    clr.w MG_JOIN
    clr.b FINISH
    jmp preparation

op_defer:
    jmp MG_END

op_match:
    tst.b CFG_ROUNDS
    beq op_skip_score
    move.w #32,INC
    move.w #$7002+18*32+11,ADDR
    move.w #$1030,d0
    add.w OP_WINS,d0
    move.w d0,DATA
    move.w #$1000,DATA
    move.w #$102d,DATA
    move.w #$1000,DATA
    move.w #$1030,d0
    add.w OP_WINS+2,d0
    move.w d0,DATA

op_skip_score:
    rts

op_threshold:
    moveq #2,d0
    cmpi.b #1,CFG_ATTACK
    bne op_frequent
    moveq #3,d0

op_frequent:
    cmpi.b #2,CFG_ATTACK
    bne op_disabled
    moveq #1,d0

op_disabled:
    cmpi.b #3,CFG_ATTACK
    bne op_check_lines
    moveq #9,d0

op_check_lines:
    move.w STAGED(a5),d1
    cmp.w d0,d1
    rts

op_charge:
    cmpi.b #1,CFG_ITEMS
    beq op_charge_off
    tst.w ACTIVE(a5)
    bne op_charge_off
    cmpi.b #3,CFG_GAUGE
    bne op_slow
    move.w #19,GAUGE(a5)
    bra op_charge_ok

op_slow:
    cmpi.b #1,CFG_GAUGE
    bne op_fast
    btst #0,NUM+1(a5)
    bne op_charge_off

op_fast:
    cmpi.b #2,CFG_GAUGE
    bne op_charge_ok
    cmpi.w #19,GAUGE(a5)
    bcc op_charge_ok
    addq.w #1,GAUGE(a5)

op_charge_ok:
    moveq #0,d0
    rts

op_charge_off:
    moveq #1,d0
    rts

op_draw:
    moveq #1,d6

op_redraw:
    move.l BAG(a5),d4
    lea OP_TOTAL,a2
    lea CFG_WEIGHT,a0
    lea op_weights,a1
    moveq #0,d0
    moveq #0,d2
    moveq #17,d3

op_distribution:
    btst #0,d4
    beq op_ignore_weight
    move.b (a0),d0
    add.b (a1,d0.w),d2

op_ignore_weight:
    addq.l #1,a0
    move.b d2,(a2)+
    lsr.l #1,d4
    dbra d3,op_distribution
    tst.b d2
    bne op_pick
    move.l #$fffff,BAG(a5)
    clr.w BAGCOUNT(a5)
    dbra d6,op_redraw
    clr.w CHARGE(a5)
    clr.w BANNER(a5)
    moveq #0,d1
    rts

op_pick:
    move.w d2,d5
    move.l RNGFX,d0
    jsr generate
    move.l d0,RNGFX
    swap d0
    andi.l #32767,d0
    divu d5,d0
    swap d0
    lea OP_TOTAL,a0
    moveq #-1,d1

op_choose:
    addq.w #1,d1
    cmp.b (a0)+,d0
    bcc op_choose
    move.w d1,d0
    lsl.w #2,d0
    lea BITS,a1
    move.l (a1,d0.w),d0
    addq.w #1,d1
    rts

op_weights:
    dc.b 2,0,1,4,8,0

op_rank:
    tst.w OP_UNRANK
    bne op_no_record
    tst.w END_GM
    beq op_qualified
    addq.l #1,OP_GMS

op_qualified:
    tst.b TWENTY
    beq op_standard
    tst.b CFG_RANK
    beq op_no_record
    lea OP_SCORES,a0
    moveq #2,d1

op_prepare_20:
    tst.l 2(a0)
    bne op_used
    tst.l 6(a0)
    bne op_used
    move.l #359999,2(a0)
    move.l #-1,6(a0)

op_used:
    adda.w #10,a0
    dbra d1,op_prepare_20
    lea OP_SCORES,a0
    moveq #0,d0
    rts

op_standard:
    bsr read_records
    lea RECORDS,a0
    moveq #0,d0
    rts

op_no_record:
    moveq #1,d0
    rts

op_today:
    lea RECORDS+30,a0
    tst.b TWENTY
    beq op_ready
    lea op_ignore_day,a0
    rts

op_ignore_day:
    dc.w 19,0,0,0,0,19,0,0,0,0,19,0,0,0,0

op_named:
    lea OP_SCORES,a0
    tst.b TWENTY
    bne op_ready
    move.w $1001f0,LAST_RANK
    move.w $1001f2,LAST_DAY
    lea RECORDS,a0
    rts

op_details:
    cmpi.b #1,OP_MENU
    bne op_more_details
    lea $3e600,a1
    moveq #0,d0
    move.b CFG_PROFILE,d0
    mulu #34,d0
    adda.w d0,a1
    move.w #$7002+3*32+2,ADDR
    moveq #33,d2
    move.w #$6100,d3
    bra op_words

op_more_details:
    cmpi.b #10,OP_MENU
    beq op_statistics
    cmpi.b #9,OP_MENU
    bne op_ready
    lea RECORDS,a0
    tst.b OP_WORK+3
    beq op_records
    lea OP_SCORES,a0

op_records:
    move.w #$7002+12,d7
    moveq #2,d6

op_record:
    tst.l 6(a0)
    beq op_empty
    cmpi.l #-1,6(a0)
    beq op_empty
    move.w d7,d0
    addi.w #8*32,d0
    move.w d0,ADDR
    lea OP_DATA+$280,a1
    lea 6(a0),a2
    moveq #2,d2

op_letter:
    moveq #0,d0
    move.b (a2)+,d0
    cmpi.w #48,d0
    bcs op_letter_ok
    moveq #46,d0

op_letter_ok:
    moveq #0,d1
    move.b (a1,d0.w),d1
    addi.w #$100,d1
    move.w d1,(a4)
    dbra d2,op_letter
    move.w d7,d0
    addi.w #18*32,d0
    move.w d0,ADDR
    lea OP_DATA+$2b0,a1
    move.w (a0),d0
    add.w d0,d0
    adda.w d0,a1
    moveq #1,d2
    move.w #$2100,d3
    bsr op_words
    move.w d7,d0
    addi.w #26*32,d0
    move.w d0,ADDR
    move.w #$100,d3
    move.l 2(a0),d0
    divu #3600,d0
    move.l d0,d4
    andi.l #65535,d0
    bsr op_pair
    move.w #$13a,(a4)
    swap d4
    moveq #0,d0
    move.w d4,d0
    divu #60,d0
    move.l d0,d4
    andi.l #65535,d0
    bsr op_pair
    move.w #$12e,(a4)
    swap d4
    move.w d4,d0
    mulu #100,d0
    divu #60,d0
    andi.l #65535,d0
    bsr op_pair

op_empty:
    adda.w #10,a0
    addq.w #2,d7
    dbra d6,op_record
    tst.b OP_RESET
    beq op_ready
    move.w #$7002+8*32+21,ADDR
    lea OP_DATA+$2d8,a1
    move.w #$7100,d3
    moveq #20,d2
    bra op_words

op_statistics:
    move.w #$2100,d3
    move.w #$7002+25*32+7,ADDR
    move.l OP_SOLOS,d0
    bsr op_counter
    move.w #$7002+25*32+9,ADDR
    move.l OP_DUELS,d0
    bsr op_counter
    move.w #$7002+25*32+13,ADDR
    move.l OP_GMS,d0
    bsr op_counter
    move.w #$7002+24*32+11,ADDR
    move.l OP_TIME,d0
    bsr op_div60
    bsr op_div60
    move.w d1,d6
    divu #60,d0
    move.l d0,d7
    andi.l #65535,d0
    lea op_factors+20,a0
    moveq #4,d2
    bsr op_counter_start
    move.w #$213a,(a4)
    swap d7
    moveq #0,d0
    move.w d7,d0
    bsr op_pair
    move.w #$213a,(a4)
    moveq #0,d0
    move.w d6,d0
    bsr op_pair
    lea OP_DATA+$2d8+21,a1
    tst.b OP_FREE
    bne op_indicator
    adda.w #9,a1

op_indicator:
    move.w #$7002+26*32+15,ADDR
    moveq #8,d2
    bsr op_words
    move.w #$7002+20*32+17,ADDR
    lea OP_DATA+$2d8+39,a1
    moveq #5,d2
    tst.w OP_UNRANK
    bne op_excluded
    tst.b TWENTY
    beq op_words
    tst.b CFG_RANK
    beq op_excluded
    adda.w #21,a1
    moveq #2,d2
    bra op_words

op_excluded:
    addq.l #6,a1
    moveq #14,d2
    bra op_words

op_div60:
    move.l d0,d1
    swap d1
    andi.l #65535,d1
    divu #60,d1
    move.w d1,d2
    move.w d0,d1
    divu #60,d1
    move.w d2,d0
    swap d0
    move.w d1,d0
    swap d1
    rts

op_counter:
    lea op_factors,a0
    moveq #9,d2

op_counter_start:
    moveq #0,d5

op_digit:
    move.l (a0)+,d1
    moveq #0,d4

op_subtract:
    cmp.l d1,d0
    bcs op_print
    sub.l d1,d0
    addq.w #1,d4
    bra op_subtract

op_print:
    or.w d4,d5
    bne op_nonzero
    tst.w d2
    beq op_nonzero
    move.w #$120,(a4)
    bra op_more_digits

op_nonzero:
    addi.w #$2130,d4
    move.w d4,(a4)

op_more_digits:
    dbra d2,op_digit
    rts

op_factors:
    dc.l 1000000000,100000000,10000000,1000000,100000,10000,1000,100,10,1

op_grey_next:
    bsr op_grey_palette
    adda.w #1056,a0
    rts

op_grey_palette:
    lea SHADES,a0
    tst.b CFG_GREY
    beq op_ready
    lea $40000,a0
    rts

op_section:
    moveq #0,d0
    move.b CFG_BG,d0
    beq op_automatic
    subq.w #1,d0
    rts

op_automatic:
    move.w LV(a5),d0
    divu #100,d0
    rts

op_grade_section:
    move.l d0,-(a7)
    bsr op_section
    move.w d0,d1
    move.l (a7)+,d0
    rts

op_grade_glow:
    tst.b CFG_HALO
    beq op_ready
    cmpi.b #2,CFG_HALO
    beq op_glow_off
    lea op_half_glow,a0
    move.b (a0,d0.w),d0
    rts

op_glow_off:
    moveq #0,d0
    rts

op_half_glow:
    dc.b 0,3,28,4,34,21,21,22,22,23,23,24,24,25,26,26,27,27,28
    dc.b 29,30,30,31,32,32,33,33,34,34,35,35,36,36,36,37,37,37,37

op_item_glow:
    tst.b CFG_HALO
    beq op_ready
    lsr.w #1,d0
    addi.w #11,d0
    rts

op_switch_speed:
    cmpi.b #4,CFG_GRAV
    beq op_ready
    eori.b #1,TWENTY
    rts
