; Render system messages with C sprites.

end_options:
    org $ff620

banner:
    move.w d1,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w d2,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    move.w d3,(a1)
    move.w d1,d0
    lsl.w #6,d0
    move.w d0,ADDR
    move.w d4,d0

column_banner:
    move.w d6,(a1)
    move.w d7,(a1)
    addq.w #1,d6
    dbra d0,column_banner
    addq.w #1,d1
    addi.w #2048,d2
    dbra d5,banner
    rts

read_balance:
    moveq #0,d0
    tst.b CABINET
    beq balance_read
    moveq #1,d0
    btst #6,WATCH
    beq balance_read
    move.b CREDITS,d0
    cmpi.b #1,COUNTRY
    bne balance_read
    cmpi.b #1,REGISTERED
    beq balance_right
    tst.b REGISTERED
    bne balance_read
    or.b CREDITS+1,d0
    rts

balance_right:
    move.b CREDITS+1,d0

balance_read:
    rts

shown_arcade:
    lea DATA,a1
    move.w #1,INC
    moveq #0,d7
    moveq #0,d4

message_title:
    move.w #BLOCKS2,d1
    move.w #40*128,d2
    move.w #(503-168)*128+1,d3
    moveq #14,d5
    move.w #TITLE_PIECE,d6
    bsr read_balance
    tst.b d0
    beq flash_title
    addi.w #15,d6

flash_title:
    move.w FRAME+2,d0
    tst.b CABINET
    beq phase_title
    tst.w WITH_PIECE
    bne phase_title
    move.w TURN,d0
    addi.w #9,d0

phase_title:
    andi.w #127,d0
    cmpi.w #96,d0
    bcs show_title
    moveq #0,d3

show_title:
    jsr invite_cabinet
    move.w #32,INC
    move.w #$7002+33*32+24,ADDR
    tst.b TWENTY
    beq cleared_mode
    move.w #4096+50,(a1)
    move.w #4096+48,(a1)
    move.w #4096+71,(a1)
    rts

cleared_mode:
    move.w d7,(a1)
    move.w d7,(a1)
    move.w d7,(a1)
    rts

launch_solo:
    lea J1,a5
    move.w #$71e6,d7
    jsr refresh_moving
    lea J1,a5
    jsr badge
    lea J1,a5
    jsr hud
    move.w #1,INC
    lea DATA,a1
    jsr next_solo
    move.w COUNTIN,d0
    jmp signal_solo
