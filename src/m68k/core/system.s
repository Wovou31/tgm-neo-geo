; Slot changes, credit display, cartridge identity and BIOS callbacks.

COUNTRY = $10fd83
DEMO_SHORT = OP_WORK+5
DEMO_SAVED = OP_SAVE+115
COUNT_VISIBLE = OP_DIP+8
PIECE_INTRO = $1000f8
SOUND_RIGHT = $100b4a
FADE_CURRENT = $100186
POSE_CURRENT = $10018a
TEXT_PORT = $3fc40
DATES_PORT = $3fd00
PALETTE_PORT = $3fda0

transition_slot:
    tst.b CABINET
    beq end_slot
    dc.w $48e7,$fffe
    jsr op_write
    dc.w $4cdf,$7fff

end_slot:
    rts

branding:
    tst.b CABINET
    beq end_slot
    tst.b $10fd82
    beq end_slot
    tst.b COUNT_VISIBLE
    bne end_slot
    move.w #32,INC
    btst #6,WATCH
    beq h_free
    moveq #0,d0
    move.b CREDITS,d0
    cmpi.b #1,COUNTRY
    bne h_right_local
    move.w #$7002+3*32+27,ADDR
    bsr h_count
    move.b CREDITS+1,d0

h_right_local:
    move.w #$7002+29*32+27,ADDR

h_count:
    lea DATA,a1
    move.w #$e061,(a1)
    move.w #$e062,(a1)
    move.w #$e063,(a1)
    move.w #$e064,(a1)
    move.w #$e065,(a1)
    move.w #0,(a1)
    move.w d0,d1
    lsr.w #4,d1
    andi.w #15,d0
    addi.w #$e066,d1
    addi.w #$e066,d0
    move.w d1,(a1)
    move.w d0,(a1)
    moveq #0,d0
    rts

h_free:
    cmpi.b #1,COUNTRY
    bne h_free_local
    move.w #$7002+3*32+27,ADDR
    moveq #7,d0

h_eraser:
    move.w #0,DATA
    dbra d0,h_eraser

h_free_local:
    move.w #$7002+29*32+27,ADDR
    move.w #$e070,d0
    moveq #7,d1

h_letter:
    move.w d0,DATA
    addq.w #1,d0
    dbra d1,h_letter
    rts

rhythm_demo:
    move.w TURN,d0
    tst.w WITH_PIECE
    bne h_normal
    cmpi.w #1220,d0
    bcs h_short
    cmpi.w #1339,d0
    bcs h_portrait
    cmpi.w #7077,d0
    bcs h_short
    cmpi.w #7196,d0
    bcs h_portrait2

h_short:
    lea DATES_PORT,a0
    moveq #1,d1
    tst.b DEMO_SHORT
    beq h_test
    cmpi.w #6025,d0
    beq render_slot
    moveq #5,d1

h_test:
    cmp.w (a0),d0
    beq h_jump
    adda.w #10,a0
    dbra d1,h_test

h_normal:
    addq.w #1,d0
    move.w d0,TURN
    rts

h_jump:
    move.w 2(a0),TURN
    move.l 4(a0),FADE_CURRENT
    move.w 8(a0),SO_INDEX
    move.w TURN,d0
    rts

render_slot:
    moveq #4,d0
    jsr sound
    jmp return_bios

h_portrait2:
    subi.w #5857,d0

h_portrait:
    addq.w #1,TURN
    subi.w #1219,d0
    cmpi.w #60,d0
    bcs h_fade
    neg.w d0
    addi.w #119,d0

h_fade:
    cmpi.w #9,d0
    bls h_palette
    moveq #0,d0
    rts

h_palette:
    mulu #32,d0
    lea PALETTE_PORT,a0
    adda.w d0,a0
    lea $400200,a1
    moveq #7,d1

h_color:
    move.l (a0)+,(a1)+
    dbra d1,h_color
    moveq #0,d0
    rts

screen_port:
    clr.l POSE_CURRENT
    clr.w TITLE_VISIBLE
    move.w #1,INC
    move.w #$8201,ADDR
    moveq #0,d0
    move.w #327,d1
    lea DATA,a1

h_hide:
    move.w d0,(a1)
    dbra d1,h_hide
    move.w #1,AES_SLOT
    moveq #0,d0
    bsr h_palette
    moveq #-1,d1
    moveq #67,d2
    move.w #$1000,d3
    lea TEXT_PORT,a0
    jsr aes_text
    moveq #104,d2
    lea TEXT_PORT+32,a0
    jsr aes_text
    move.w #142,d2
    lea TEXT_PORT+64,a0
    jsr aes_text
    move.w #32,INC
    rts

coin_bios:
    tst.w PIECE_INTRO
    beq h_read
    subq.w #1,PIECE_INTRO
    moveq #0,d1
    rts

h_read:
    moveq #0,d1
    move.b CREDITS,d0
    cmp.b SO_CREDIT,d0
    bls h_left
    moveq #1,d1

h_left:
    move.b d0,SO_CREDIT
    cmpi.b #1,COUNTRY
    bne h_balance
    move.b CREDITS+1,d0
    cmp.b SOUND_RIGHT,d0
    bls h_two
    moveq #1,d1

h_two:
    move.b d0,SOUND_RIGHT

h_balance:
    tst.b d1
    rts

invite_cabinet:
    cmpi.b #1,COUNTRY
    bne h_shared
    move.w #$8200+BLOCKS2,ADDR
    moveq #20,d0

h_zero:
    move.w d7,(a1)
    dbra d0,h_zero
    tst.w d3
    beq h_done
    btst #6,WATCH
    beq h_shared
    tst.b CREDITS
    beq h_right
    tst.b CREDITS+1
    bne h_shared
    lea TEXT_PORT+96,a0
    bra h_player

h_right:
    tst.b CREDITS+1
    beq h_shared
    lea TEXT_PORT+128,a0

h_player:
    moveq #-1,d1
    move.w #161,d2
    moveq #0,d3
    move.w #BLOCKS2,AES_SLOT
    jmp aes_text

h_shared:
    jmp banner

h_done:
    rts
