; AES mode, training, pause handling and memory card support.

AES_DIM = $3e700
AES_FONT = $34000
AES_LIST = AES_FONT+$300
AES_NAMES = AES_FONT+$400
AES_PAL = AES_FONT+$600
AES_PAGE = $100ac0
AES_ROW = $100ac1
AES_PAUSE = $100ac2
AES_DIRECT = $100ac3
AES_CARD = $100ac4
AES_SLOT = $100ac6
AES_BUFFER = $100ac8
AES_NOTICE = $100ae8
AES_TILES = $100bc0
AES_Y = $100aec
AES_TROW = $100aee
AES_SCRATCH = $101000
AES_RAM = $101014

aes_boot:
    lea AES_PAGE,a0
    moveq #15,d0

aes_boot_clear:
    clr.l (a0)+
    dbra d0,aes_boot_clear
    clr.l SESSION_RANK
    bsr first_records
    bsr op_new
    bsr aes_load_card
    move.b #1,STATE_BIOS
    clr.w IN_GAME
    move.b #3,$320000
    rts

aes_options:
    lea OP_STORE,a0
    lea OP_CONF,a1
    bsr op_copy
    move.b #1,CFG_EXTRA
    bra op_defaults

aes_tick:
    cmpi.b #4,AES_PAGE
    beq aes_home
    tst.b PLAYERS
    bne aes_playing
    tst.b OP_MENU
    beq aes_not_options
    bsr op_menu_input
    bra aes_idle

aes_not_options:
    tst.b AES_PAGE
    bne aes_select
    bsr op_shortcut
    beq aes_extra
    move.b EDGE+2,d0
    andi.b #5,d0
    bne aes_home
    jsr menu
    jmp next_local

aes_extra:
    move.b #4,AES_ROW
    bra aes_settings

aes_playing:
    tst.b AES_PAUSE
    bne aes_frozen
    tst.b FINISH
    bne aes_normal
    tst.w END_AGE
    bne aes_normal
    btst #0,EDGE+2
    beq aes_check_join
    btst #7,NOW
    bne aes_normal
    move.b #1,AES_PAUSE
    bra aes_pause_on

aes_check_join:
    btst #2,EDGE+2
    beq aes_normal
    cmpi.b #2,PLAYERS
    beq aes_pause_second
    tst.b CFG_TRAIN
    bne aes_normal
    tst.w MG_WAITING
    bne aes_normal
    jsr op_before_join
    move.w #1,MG_JOIN
    move.b #3,REGISTERED
    move.b #1,IN_GAME+1
    jmp inviting_known

aes_pause_second:
    move.b #2,AES_PAUSE

aes_pause_on:
    moveq #10,d0
    jsr sound
    lea $400120,a0
    lea AES_BUFFER,a1
    moveq #7,d0

aes_keep_tone:
    move.l (a0)+,(a1)+
    dbra d0,aes_keep_tone
    lea AES_PAL+96,a0
    move.w 4(a0),$400124
    move.w 8(a0),$400128
    lea AES_PAL+110,a0
    lea $40012e,a1
    moveq #8,d0

aes_pause_tone:
    move.w (a0)+,(a1)+
    dbra d0,aes_pause_tone
    move.w #$9160,d0
    bsr aes_pause_text
    bra aes_freeze_frame

aes_frozen:
    move.b EDGE,d0
    or.b EDGE+1,d0
    btst #7,d0
    beq aes_try_resume
    moveq #4,d0
    jsr sound
    bra aes_end

aes_try_resume:
    moveq #1,d0
    cmpi.b #1,AES_PAUSE
    beq aes_owner
    moveq #4,d0

aes_owner:
    and.b EDGE+2,d0
    beq aes_stopped
    clr.b AES_PAUSE
    moveq #11,d0
    jsr sound
    lea AES_BUFFER,a0
    lea $400120,a1
    moveq #7,d0

aes_game_tone:
    move.l (a0)+,(a1)+
    dbra d0,aes_game_tone
    moveq #0,d0
    bsr aes_pause_text
    bra aes_normal

aes_stopped:
    moveq #13,d0
    jsr sound

aes_freeze_frame:
    subq.l #1,FRAME

aes_idle:
    clr.b BUSY
    jmp loop

aes_normal:
    jmp game_cabinet

aes_pause_text:
    lea AES_TILES,a0
    cmpi.b #1,PLAYERS
    bne aes_pause_dual
    move.w #$700f+16*32,d1
    tst.w d0
    beq aes_pause_solo
    move.w #$916e,d0

aes_pause_solo:
    moveq #7,d2
    bra aes_pause_row

aes_pause_dual:
    move.w #$700f+4*32,d1
    bsr aes_pause_fix
    move.w #$700f+29*32,d1
    tst.b AES_PAUSE
    beq aes_pause_fix
    move.w #$9160,d0

aes_pause_fix:
    moveq #6,d2

aes_pause_row:
    move.w #1,INC

aes_pause_letter:
    move.w d1,ADDR
    tst.w d0
    beq aes_pause_blank
    move.w DATA,(a0)+
    move.w d1,d3
    addq.w #1,d3
    move.w d3,ADDR
    nop
    move.w DATA,(a0)+
    move.w d1,ADDR
    move.w d0,DATA
    addq.w #1,d0
    move.w d0,DATA
    addq.w #1,d0
    bra aes_pause_more

aes_pause_blank:
    move.w (a0)+,DATA
    move.w (a0)+,DATA

aes_pause_more:
    addi.w #32,d1
    dbra d2,aes_pause_letter
    move.w #32,INC
    rts

aes_rematch:
    tst.b CFG_REPLAY
    beq aes_end
    clr.l OP_WINS
    addq.l #1,OP_DUELS
    bra op_restart_round

aes_end:
    move.l #$10f300,a7
    move.w #0,$2ffff0
    moveq #4,d0
    jsr sound
    bra aes_commit

aes_saved:
    move.l #$10f300,a7
    move.b #1,AES_NOTICE

aes_commit:
    bsr aes_save_card
    move.b #4,AES_PAGE
    bra aes_idle

aes_cancel:
    move.l #$10f300,a7

aes_home:
    moveq #4,d0
    jsr sound
    moveq #12,d0
    jsr sound
    clr.b PLAYERS
    clr.b INPUT
    clr.b REGISTERED
    clr.w IN_GAME
    clr.b FINISH
    clr.w END_AGE
    clr.w END_ACTIVE
    clr.w MG_WAITING
    clr.w MG_RESUME
    clr.w MG_JOIN
    clr.b AES_PAUSE
    clr.b AES_DIRECT
    tst.b AES_PAGE
    beq aes_keep_speed
    clr.b TWENTY

aes_keep_speed:
    move.b #1,STATE_BIOS
    bsr op_init
    bsr op_mix
    move.b #1,AES_PAGE
    bsr aes_background
    bsr aes_main_paint
    bra aes_idle

aes_select:
    bsr op_shortcut
    beq aes_extra
    cmpi.b #2,AES_PAGE
    beq aes_training
    btst #7,EDGE
    beq aes_main_back
    bsr op_switch_speed
    bra aes_main_refresh

aes_main_back:
    btst #5,EDGE
    bne aes_to_title
    btst #0,EDGE
    beq aes_main_down
    tst.b AES_ROW
    bne aes_main_prev
    move.b #6,AES_ROW

aes_main_prev:
    subq.b #1,AES_ROW
    bra aes_main_refresh

aes_main_down:
    btst #1,EDGE
    beq aes_main_press
    addq.b #1,AES_ROW
    cmpi.b #6,AES_ROW
    bcs aes_main_refresh
    clr.b AES_ROW

aes_main_refresh:
    bsr aes_main_paint
    bra aes_idle

aes_to_title:
    clr.w AES_PAGE
    moveq #0,d6
    jmp input_title

aes_main_press:
    btst #4,EDGE
    bne aes_launch
    btst #0,EDGE+2
    beq aes_idle

aes_launch:
    tst.b AES_ROW
    beq aes_one
    cmpi.b #1,AES_ROW
    beq aes_two
    cmpi.b #2,AES_ROW
    beq aes_prepare_training
    cmpi.b #4,AES_ROW
    beq aes_settings
    move.b #9,AES_DIRECT
    cmpi.b #3,AES_ROW
    beq aes_settings
    move.b #8,AES_DIRECT

aes_settings:
    moveq #4,d0
    jsr sound
    move.b #3,AES_PAGE
    move.b AES_DIRECT,OP_MENU
    bne aes_enter_page
    move.b #1,OP_MENU

aes_enter_page:
    clr.b OP_ROW
    clr.b OP_RESET
    clr.l OP_WORK
    move.b #1,OP_REARM
    bsr aes_background
    bsr aes_page
    bra aes_idle

aes_prepare_training:
    move.b #2,AES_PAGE
    clr.b AES_TROW
    bsr aes_background
    bra aes_update_training

aes_training:
    btst #5,EDGE
    bne aes_home
    btst #0,EDGE+2
    bne aes_practice
    btst #0,EDGE
    beq aes_training_down
    tst.b AES_TROW
    bne aes_training_up
    move.b #3,AES_TROW

aes_training_up:
    subq.b #1,AES_TROW
    bra aes_update_training

aes_training_down:
    btst #1,EDGE
    beq aes_training_select
    addq.b #1,AES_TROW
    cmpi.b #3,AES_TROW
    bcs aes_update_training
    clr.b AES_TROW
    bra aes_update_training

aes_training_select:
    move.b EDGE,d0
    andi.b #28,d0
    beq aes_idle
    cmpi.b #2,AES_TROW
    bne aes_training_value
    btst #4,EDGE
    beq aes_idle

aes_practice:
    clr.b TWENTY
    move.b #1,CFG_TRAIN
    move.b #1,CFG_GHOST
    bsr op_defaults
    bra aes_one

aes_training_value:
    lea CFG_LEVEL,a0
    moveq #10,d0
    tst.b AES_TROW
    beq aes_training_change
    lea CFG_GRAV,a0
    moveq #5,d0

aes_training_change:
    btst #2,EDGE
    beq aes_training_add
    tst.b (a0)
    bne aes_training_dec
    move.b d0,(a0)

aes_training_dec:
    subq.b #1,(a0)
    bra aes_update_training

aes_training_add:
    addq.b #1,(a0)
    cmp.b (a0),d0
    bhi aes_update_training
    clr.b (a0)

aes_update_training:
    bsr aes_training_paint
    bra aes_idle

aes_two:
    move.b #3,REGISTERED
    move.b #1,IN_GAME+1
    bra aes_start

aes_one:
    move.b #1,REGISTERED

aes_start:
    moveq #9,d0
    jsr sound
    lea BASEPAL,a0
    lea $400000,a1
    moveq #127,d0

aes_game_palette:
    move.l (a0)+,(a1)+
    dbra d0,aes_game_palette
    move.w #0,$2ffff0
    clr.b AES_PAGE
    clr.w MG_JOIN
    move.w #1,MG_FIRST
    move.b #2,STATE_BIOS
    move.b #1,IN_GAME
    clr.l $10013c
    clr.l RNGFX
    jmp inviting_known

shown_menu:
    tst.b $10fd82
    beq aes_prompt
    jmp shown_arcade

aes_prompt:
    move.w #1,INC
    move.w #BLOCKS2,AES_SLOT
    move.w TURN,d0
    addi.w #9,d0
    andi.w #127,d0
    cmpi.w #96,d0
    bcc aes_prompt_off
    moveq #0,d0
    moveq #-1,d1
    move.w #161,d2
    moveq #0,d3
    bsr aes_string
    bra aes_prompt_end

aes_prompt_off:
    move.w #$8200+BLOCKS2,ADDR
    moveq #9,d0

aes_blink:
    move.w #0,DATA
    dbra d0,aes_blink

aes_prompt_end:
    move.w #BLOCKS2+10,AES_SLOT
    tst.b TWENTY
    beq aes_no_speed
    moveq #30,d0
    move.w #260,d1
    move.w #208,d2
    moveq #0,d3
    bsr aes_string
    bra aes_prompt_return

aes_no_speed:
    move.w #$8200+BLOCKS2+10,ADDR
    move.w #0,DATA
    move.w #0,DATA
    move.w #0,DATA

aes_prompt_return:
    move.w #32,INC
    rts

aes_background:
    jsr load
    move.w #1,INC
    lea AES_PAL,a0
    lea $400000+13*32,a1
    moveq #23,d0

aes_colors:
    move.l (a0)+,(a1)+
    dbra d0,aes_colors
    lea PAL0,a0
    cmpi.b #1,AES_PAGE
    beq aes_bright
    lea AES_DIM,a0

aes_bright:
    lea $400200,a1
    move.w #1119,d0

aes_wall:
    move.l (a0)+,(a1)+
    dbra d0,aes_wall
    lea PAL0+4480,a0
    lea DATA,a1
    moveq #1,d1
    moveq #0,d2

aes_column:
    move.w d1,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w d2,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    cmpi.b #1,AES_PAGE
    bne aes_panel
    move.w #$058a,(a1)
    move.w d1,d0
    lsl.w #6,d0
    move.w d0,ADDR
    moveq #19,d0

aes_head:
    move.w (a0)+,(a1)
    dbra d0,aes_head
    adda.w #16,a0
    bra aes_next_column

aes_panel:
    move.w #$f80e,(a1)
    move.w d1,d0
    lsl.w #6,d0
    move.w d0,ADDR
    lea aes_pattern,a2
    moveq #13,d4

aes_back_tile:
    moveq #0,d0
    move.b (a2)+,d0
    move.w (a0,d0.w),(a1)
    addq.w #2,d0
    move.w (a0,d0.w),d3
    moveq #0,d0
    move.b (a2)+,d0
    or.w d0,d3
    move.w d3,(a1)
    dbra d4,aes_back_tile
    adda.w #56,a0

aes_next_column:
    addi.w #2048,d2
    addq.w #1,d1
    cmpi.w #21,d1
    bcs aes_column
    rts

aes_pattern:
    dc.b 0,0,4,0,4,2,0,2,0,0,4,0,4,2,0,2,0,0,4,0,4,2,0,2,0,0,4,0

aes_string:
    lea AES_NAMES,a0
    add.w d0,d0
    move.w (a0,d0.w),d0
    lea AES_FONT,a0
    adda.w d0,a0
    bra aes_text

aes_value:
    addi.w #176,d0
    lea AES_NAMES,a0
    add.w d0,d0
    move.w (a0,d0.w),d0
    lea AES_FONT,a0
    adda.w d0,a0
    add.w d4,d4
    move.w (a0,d4.w),d0
    lea AES_FONT,a0
    adda.w d0,a0

aes_text:
    dc.w $48e7,$7ffe
    lea AES_FONT,a1
    tst.w d1
    bpl aes_position
    move.l a0,a2
    moveq #0,d4

aes_measure:
    moveq #0,d0
    move.b (a2)+,d0
    beq aes_anchor
    mulu #6,d0
    addq.w #4,d0
    add.w (a1,d0.w),d4
    bra aes_measure

aes_anchor:
    cmpi.w #-1,d1
    beq aes_center
    move.w #294,d1
    sub.w d4,d1
    bra aes_position

aes_center:
    move.w #322,d1
    sub.w d4,d1
    lsr.w #1,d1

aes_position:
    neg.w d2
    addi.w #496,d2
    lsl.w #7,d2
    addq.w #1,d2
    move.w AES_SLOT,d5
    lea DATA,a3

aes_next:
    moveq #0,d0
    move.b (a0)+,d0
    beq aes_text_done
    mulu #6,d0
    move.l a1,a2
    adda.w d0,a2
    tst.w (a2)
    beq aes_space
    move.w d5,d4
    addi.w #$8400,d4
    move.w d4,ADDR
    move.w d1,d6
    lsl.w #7,d6
    move.w d6,(a3)
    subi.w #$200,d4
    move.w d4,ADDR
    move.w d2,(a3)
    move.w d5,d4
    lsl.w #6,d4
    move.w d4,ADDR
    move.w (a2),(a3)
    move.w 2(a2),d6
    or.w d3,d6
    move.w d6,(a3)
    addq.w #1,d5

aes_space:
    add.w 4(a2),d1
    bra aes_next

aes_text_done:
    move.w d5,AES_SLOT
    dc.w $4cdf,$7ffe
    rts

aes_refresh:
    move.w #1,INC
    move.w #$8200+21,ADDR
    move.w #359,d0
    moveq #0,d1

aes_clean:
    move.w d1,DATA
    dbra d0,aes_clean
    move.w #21,AES_SLOT
    rts

aes_main_paint:
    bsr aes_refresh
    moveq #0,d7
    moveq #111,d2

aes_main_label:
    move.w #$d00,d3
    cmp.b AES_ROW,d7
    bne aes_unselected
    move.w #$e00,d3
    moveq #31,d0
    moveq #86,d1
    bsr aes_string
    moveq #32,d0
    move.w #218,d1
    bsr aes_string

aes_unselected:
    moveq #40,d0
    add.w d7,d0
    moveq #-1,d1
    bsr aes_string
    addi.w #17,d2
    addq.w #1,d7
    cmpi.w #6,d7
    bcs aes_main_label
    tst.b TWENTY
    beq aes_notice
    moveq #30,d0
    moveq #20,d1
    moveq #15,d2
    move.w #$e00,d3
    bsr aes_string

aes_notice:
    tst.b AES_NOTICE
    beq op_ready
    clr.b AES_NOTICE
    moveq #15,d2
    tst.b AES_CARD
    bne aes_card_label
    moveq #35,d0
    moveq #-2,d1
    move.w #$f00,d3
    bra aes_string

aes_training_paint:
    bsr aes_refresh
    moveq #2,d0
    moveq #-1,d1
    moveq #22,d2
    move.w #$e00,d3
    bsr aes_string
    moveq #0,d7
    moveq #67,d2

aes_train_line:
    move.w #$d00,d3
    cmp.b AES_TROW,d7
    bne aes_train_normal
    move.w #$e00,d3
    moveq #31,d0
    moveq #28,d1
    bsr aes_string

aes_train_normal:
    moveq #3,d0
    add.w d7,d0
    moveq #48,d1
    bsr aes_string
    cmpi.w #2,d7
    beq aes_train_footer
    moveq #5,d0
    sub.w d7,d0
    lea OP_CONF,a0
    moveq #0,d4
    move.b (a0,d0.w),d4
    moveq #-2,d1
    bsr aes_value
    addi.w #27,d2
    addq.w #1,d7
    bra aes_train_line

aes_train_footer:
    moveq #9,d0
    bra aes_footer

aes_page:
    bsr aes_refresh
    moveq #50,d0
    add.b OP_MENU,d0
    moveq #-1,d1
    moveq #9,d2
    move.w #$e00,d3
    bsr aes_string
    moveq #0,d6
    move.b OP_MENU,d6
    subq.w #1,d6
    move.w d6,d5
    mulu #10,d5
    addi.w #64,d5
    lsl.w #4,d6
    lea AES_LIST,a5
    adda.w d6,a5
    moveq #0,d7
    moveq #34,d2

aes_labels:
    move.w #$d00,d3
    cmp.b OP_ROW,d7
    bne aes_ordinary
    move.w #$e00,d3
    moveq #31,d0
    moveq #11,d1
    bsr aes_string

aes_ordinary:
    move.w d5,d0
    add.w d7,d0
    moveq #28,d1
    bsr aes_string
    moveq #0,d0
    lea 1(a5),a0
    move.b (a0,d7.w),d0
    cmpi.w #100,d0
    bcc aes_more
    lea OP_CONF,a0
    cmpi.w #48,d0
    bcs aes_field
    lea OP_WORK-48,a0

aes_field:
    moveq #0,d4
    move.b (a0,d0.w),d4
    moveq #-2,d1
    bsr aes_value

aes_more:
    addi.w #16,d2
    addq.w #1,d7
    cmp.b (a5),d7
    bcs aes_labels
    cmpi.b #9,OP_MENU
    beq aes_ranks
    cmpi.b #10,OP_MENU
    beq aes_stats
    cmpi.b #11,OP_MENU
    beq aes_warning
    moveq #10,d0
    cmpi.b #8,OP_MENU
    beq aes_footer
    moveq #8,d0

aes_footer:
    moveq #-1,d1
    move.w #199,d2
    move.w #$f00,d3
    bra aes_string

aes_warning:
    moveq #20,d0
    moveq #-1,d1
    moveq #92,d2
    bsr aes_string
    moveq #21,d0
    bra aes_footer

aes_ranks:
    move.w #$f00,d3
    moveq #78,d2
    moveq #11,d0
    moveq #38,d1
    bsr aes_string
    moveq #12,d0
    moveq #122,d1
    bsr aes_string
    moveq #13,d0
    move.w #231,d1
    bsr aes_string
    lea RECORDS,a5
    tst.b OP_WORK+3
    beq aes_first
    lea OP_SCORES,a5

aes_first:
    moveq #0,d6
    moveq #100,d2
    moveq #2,d7

aes_rank_row:
    tst.l 6(a5)
    beq aes_next_rank
    cmpi.l #-1,6(a5)
    beq aes_next_rank
    cmpi.w #18,(a5)
    bhi aes_next_rank
    lea OP_DATA+$280,a1
    moveq #1,d6
    lea 6(a5),a2
    lea AES_BUFFER,a0
    moveq #2,d4

aes_initials:
    moveq #0,d0
    move.b (a2)+,d0
    cmpi.w #46,d0
    bcc aes_got_name
    move.b (a1,d0.w),(a0)+
    dbra d4,aes_initials

aes_got_name:
    clr.b (a0)
    lea AES_BUFFER,a0
    moveq #42,d1
    move.w #$d00,d3
    bsr aes_text
    move.w (a5),d0
    add.w d0,d0
    lea OP_DATA+$2b0,a1
    move.w (a1,d0.w),AES_BUFFER
    clr.b AES_BUFFER+2
    lea AES_BUFFER,a0
    move.w #135,d1
    move.w #$e00,d3
    bsr aes_text
    move.l 2(a5),d0
    cmpi.l #359999,d0
    bls aes_time_valid
    move.l #359999,d0

aes_time_valid:
    move.w d2,AES_Y
    bsr aes_time
    move.w AES_Y,d2
    addi.w #21,d2
    bra aes_rank_next

aes_next_rank:
    addi.w #21,d2

aes_rank_next:
    adda.w #10,a5
    dbra d7,aes_rank_row
    tst.b d6
    bne aes_pending
    moveq #14,d0
    moveq #-1,d1
    moveq #125,d2
    bsr aes_string

aes_pending:
    moveq #8,d0
    tst.b OP_RESET
    beq aes_footer
    moveq #15,d0
    moveq #-1,d1
    move.w #175,d2
    move.w #$e00,d3
    bsr aes_string
    moveq #21,d0
    bra aes_footer

aes_stats:
    lea OP_SOLOS,a5
    moveq #0,d7
    moveq #70,d2

aes_stat_row:
    move.w #$d00,d3
    moveq #28,d1
    moveq #16,d0
    add.w d7,d0
    bsr aes_string
    move.w d2,AES_Y
    move.l (a5)+,d0
    cmpi.w #2,d7
    bne aes_count
    jsr op_div60
    bsr aes_time
    bra aes_stat_next

aes_count:
    lea AES_BUFFER,a0
    lea op_factors,a1
    moveq #9,d4
    moveq #0,d5

aes_count_digit:
    move.l (a1)+,d1
    moveq #0,d2

aes_count_sub:
    cmp.l d1,d0
    bcs aes_count_done
    sub.l d1,d0
    addq.w #1,d2
    bra aes_count_sub

aes_count_done:
    or.b d2,d5
    bne aes_count_emit
    tst.w d4
    bne aes_skip_zero

aes_count_emit:
    addi.b #48,d2
    move.b d2,(a0)+

aes_skip_zero:
    dbra d4,aes_count_digit
    bsr aes_right_number

aes_stat_next:
    move.w AES_Y,d2
    addi.w #21,d2
    addq.w #1,d7
    cmpi.w #4,d7
    bcs aes_stat_row
    moveq #22,d0
    moveq #28,d1
    move.w #$d00,d3
    bsr aes_string
    bsr aes_card_label
    moveq #7,d0
    bra aes_footer

aes_card_label:
    move.w #$f00,d3
    moveq #-2,d1
    moveq #23,d0
    tst.b AES_CARD
    beq aes_string
    moveq #24,d0
    cmpi.b #2,AES_CARD
    beq aes_string
    moveq #25,d0
    cmpi.b #3,AES_CARD
    beq aes_string
    moveq #36,d0
    bra aes_string

aes_time:
    lea AES_BUFFER,a0
    cmpi.l #359999,d0
    bls aes_within
    move.l #359999,d0

aes_within:
    divu #3600,d0
    move.l d0,d5
    bsr aes_pair
    move.b #58,(a0)+
    swap d5
    moveq #0,d0
    move.w d5,d0
    divu #60,d0
    move.l d0,d5
    bsr aes_pair
    move.b #58,(a0)+
    swap d5
    move.w d5,d0
    cmpi.b #9,OP_MENU
    bne aes_final_pair
    mulu #100,d0
    divu #60,d0

aes_final_pair:
    bsr aes_pair

aes_right_number:
    clr.b (a0)
    lea AES_BUFFER,a0
    move.w AES_Y,d2
    moveq #-2,d1
    move.w #$d00,d3
    bra aes_text

aes_pair:
    andi.l #65535,d0
    divu #10,d0
    addi.b #48,d0
    move.b d0,(a0)+
    swap d0
    addi.b #48,d0
    move.b d0,(a0)+
    rts

aes_card:
    move.b d0,$10fdc4
    move.l #AES_SCRATCH,$10fdc8
    move.w #220,$10fdcc
    move.w #$9995,$10fdce
    clr.w $10fdd0
    jsr $c00468
    moveq #0,d0
    move.b $10fdc6,d0
    rts

aes_checksum:
    lea AES_RAM,a0
    move.l #$41455331,d0
    moveq #95,d1

aes_check_next:
    rol.l #5,d0
    add.w (a0)+,d0
    dbra d1,aes_check_next
    rts

aes_inspect:
    clr.b AES_CARD
    clr.l AES_RAM+192
    moveq #2,d0
    bsr aes_card
    cmpi.b #$80,d0
    beq aes_not_loaded
    move.b #1,AES_CARD
    cmpi.b #$82,d0
    beq aes_not_loaded
    tst.b d0
    bne aes_bad_card
    cmpi.l #$41455331,AES_RAM+192
    bne aes_bad_card
    bsr aes_checksum
    cmp.l AES_RAM+196,d0
    bne aes_bad_card
    moveq #1,d0
    rts

aes_bad_card:
    move.b #2,AES_CARD

aes_not_loaded:
    moveq #0,d0
    rts

aes_load_card:
    bsr aes_inspect
    tst.b d0
    beq aes_no_save
    lea AES_RAM,a0
    lea OP_SAVE,a1
    bsr aes_copy
    bra op_restore

aes_no_save:
    rts

aes_save_card:
    bsr op_write
    bsr aes_inspect
    cmpi.b #1,AES_CARD
    bne aes_no_save
    lea aes_card_name,a0
    lea AES_SCRATCH,a1
    moveq #4,d0

aes_write_title:
    move.l (a0)+,(a1)+
    dbra d0,aes_write_title
    lea OP_SAVE,a0
    bsr aes_copy
    move.l #$41455331,AES_RAM+192
    bsr aes_checksum
    move.l d0,AES_RAM+196
    moveq #3,d0
    bsr aes_card
    tst.b d0
    bne aes_bad_card
    move.b #3,AES_CARD
    rts

aes_copy:
    moveq #47,d0

aes_copy_word:
    move.l (a0)+,(a1)+
    dbra d0,aes_copy_word
    rts

aes_card_name:
    dc.l $54474d20,$54484520,$4752414e,$44204d41,$53544552
