; Use an independent all-clear timer for each player.

bravo:
    bra bravo_launch
    bra badge_repaint
    bra bravo_column

bravo_launch:
    move.w #1,INC
    lea DATA,a1
    lea BRAVO1,a4
    move.w #PROJ1+95,d6
    moveq #60,d5
    moveq #0,d7
    cmpi.b #2,PLAYERS
    beq bravo_dual
    move.w #160,d5
    move.w #PROJ1+91,d6
    moveq #64,d7
    bsr bravo_well
    bra bravo_return

bravo_dual:
    bsr bravo_well
    lea BRAVO2,a4
    move.w #PROJ2+95,d6
    move.w #260,d5
    moveq #32,d7
    bsr bravo_well

bravo_return:
    move.w #32,INC
    rts

bravo_well:
    tst.w (a4)
    beq bravo_done
    cmpi.w #32,d7
    beq bravo_occupancy2
    tst.w $100150
    bne bravo_paused
    bra bravo_active

bravo_occupancy2:
    tst.w $100152
    bne bravo_paused

bravo_active:
    tst.b FINISH
    bne bravo_halt
    subq.w #1,(a4)
    beq bravo_halt
    move.w #200,d3
    sub.w (a4),d3
    bcc.s bravo_banner
    cmpi.w #-2,d3
    bne bravo_done
    cmpi.w #64,d7
    beq reward_bravo
    rts

bravo_banner:
    tst.w d3
    bne bravo_continue
    lea OR_BRAVO,a0
    lea $400000+156*32,a2
    bsr bravo_palette

bravo_continue:
    btst #0,d3
    bne bravo_spark
    lea LETTERS_BRAVO,a0
    cmpi.w #64,d7
    bne bravo_blink
    adda.w #80,a0

bravo_blink:
    btst #1,d3
    beq bravo_text
    adda.w #40,a0

bravo_text:
    move.w d6,d0
    cmpi.w #64,d7
    bne bravo_before
    addi.w #12,d0

bravo_before:
    move.w d5,d1
    subi.w #40,d1
    move.w #(496-108)*128+2,d2
    bsr bravo_column
    moveq #4,d2
    moveq #0,d4

bravo_word:
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    addi.w #64,d0
    dbra d2,bravo_word

bravo_spark:
    subq.w #1,d3
    bcs bravo_done
    cmpi.w #64,d7
    bne bravo_powerup
    sub.w P_OVERRUN,d3
    bcs bravo_done

bravo_powerup:
    cmpi.w #60,d3
    beq bravo_extinguish
    bhi bravo_done
    cmpi.w #64,d7
    bne bravo_duel_color
    jsr shard_solo
    jmp burst_solo

bravo_duel_color:
    move.w d3,d0
    mulu #96,d0
    add.w d7,d0
    lea SHADES_BRAVO,a0
    adda.w d0,a0
    lea $400000+241*32,a2
    cmpi.w #32,d7
    bne bravo_colors
    lea $400000+242*32,a2

bravo_colors:
    bsr bravo_palette

bravo_fire:
    lea FIRE_BRAVO,a0
    mulu #480,d3
    adda.w d3,a0
    move.w d6,d0
    cmpi.w #64,d7
    beq bravo_with_bonus
    addq.w #5,d0

bravo_with_bonus:
    move.w d5,d1
    subi.w #96,d1
    move.w #(496-34)*128+10,d2
    bsr bravo_column
    moveq #11,d2

bravo_rays:
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,d1
    or.w d4,d1
    move.w d1,(a1)
    addi.w #64,d0
    dbra d2,bravo_rays

bravo_done:
    rts

bravo_column:
    move.w d0,d4
    addi.w #$8400,d4
    move.w d4,ADDR
    lsl.w #7,d1
    move.w d1,(a1)
    subi.w #$200,d4
    move.w d4,ADDR
    move.w d2,(a1)
    lsl.w #6,d0
    andi.w #31,d2
    cmpi.w #2,d2
    beq bravo_short
    move.w #241*256,d4
    cmpi.w #32,d7
    bne bravo_long
    move.w #242*256,d4

bravo_long:
    moveq #10,d2
    bra bravo_link

bravo_short:
    moveq #3,d2

bravo_link:
    move.w #64,(a1)
    dbra d2,bravo_link
    rts

bravo_palette:
    moveq #7,d0

bravo_copy:
    move.l (a0)+,(a2)+
    dbra d0,bravo_copy
    rts

bravo_paused:
    clr.w (a4)
    addi.w #$8200,d6
    move.w d6,ADDR
    moveq #16,d2
    moveq #0,d0

bravo_clear:
    move.w d0,(a1)
    dbra d2,bravo_clear
    rts

bravo_halt:
    clr.w (a4)
    moveq #16,d2
    bra bravo_mask

bravo_extinguish:
    cmpi.w #64,d7
    beq bravo_single
    addq.w #5,d6

bravo_single:
    moveq #11,d2

bravo_mask:
    addi.w #$8200,d6
    move.w d6,ADDR
    moveq #0,d0

bravo_hidden:
    move.w d0,(a1)
    dbra d2,bravo_hidden
    lea MOVING_PAL+(241-157)*32,a0
    lea $400000+241*32,a2
    cmpi.w #64,d7
    bne bravo_one_palette
    bsr bravo_palette
    bra bravo_palette

bravo_one_palette:
    cmpi.w #32,d7
    bne bravo_palette
    adda.w #32,a0
    adda.w #32,a2
    bra bravo_palette

reward_bravo:
    addq.w #1,COUNT_BRAVO

badge_repaint:
    lea BADGE_BRAVO,a0
    lea $400000+157*32,a2
    bsr bravo_palette
    move.w #(PROJ1+108)*64,ADDR
    move.w (a0)+,(a1)
    move.w (a0),(a1)
    move.w #$8200+PROJ1+108,ADDR
    move.w #(496-95)*128+1,(a1)
    move.w #$8400+PROJ1+108,ADDR
    cmpi.b #2,REGISTERED
    beq badge_right
    move.w #93*128,(a1)
    move.w #84*128,d2
    bra badge_place

badge_right:
    move.w #210*128,(a1)
    move.w #228*128,d2
    cmpi.w #10,COUNT_BRAVO
    bcs badge_place
    addi.w #8*128,d2
    cmpi.w #100,COUNT_BRAVO
    bcs badge_place
    addi.w #8*128,d2

badge_place:
    move.w #PROJ1+109,d1
    move.w #(496-101)*128+1,d3
    moveq #2,d5
    move.w #VALUES,d6
    move.w #10*256,d7
    tst.b TWENTY
    bne count_gold
    cmpi.w #500,J1+LV
    bcs count_bravo

count_gold:
    move.b #1,BRAVO_OR
    addi.w #11,d6
    addi.w #256,d7

count_bravo:
    moveq #0,d0
    move.w COUNT_BRAVO,d0
    jmp decimal_solo
