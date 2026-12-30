; Particle paths used by TRANSFORM and HARD BLOCK.

jmp calculation_light
    jmp show_grains
LIST_GRAINS = $106400
TONES_GRAINS = $106600
CLEARED_GRAINS = $106d00
SUMS_GRAINS = $10a700

calculation_light:
    move.l a6,d0
    eori.l #$800,d0
    move.l d0,a0
    move.w #PROJ1+56,d6
    lea BACKGROUND_RAIN1,a1
    lea SILHOUETTES1,a5
    moveq #50,d7
    cmpi.w #11,VIEW(a0)
    beq begin_grains
    cmpi.w #14,VIEW(a0)
    beq begin_grains
    adda.w #1024,a0
    cmpi.w #11,VIEW(a0)
    beq grains_rights
    cmpi.w #14,VIEW(a0)
    bne end_grains

grains_rights:
    move.w #PROJ2+56,d6
    lea BACKGROUND_RAIN2,a1
    lea SILHOUETTES2,a5
    move.w #253,d7

begin_grains:
    move.w FLASH(a0),d0
    subq.w #3,d0
    cmpi.w #62,d0
    bcc end_grains
    move.w d6,LIST_GRAINS
    move.w d7,LIST_GRAINS+4
    move.l a1,LIST_GRAINS+6
    move.w NX(a0),d5
    subq.w #2,d5
    move.w d5,d0
    mulu #1296,d0
    adda.w d0,a5
    move.l a5,d2
    cmpi.w #$220,RESERVED(a0)
    beq same_preview
    cmp.l $106de0,d2
    beq same_preview
    move.l d2,$106de0
    move.l a5,a3
    lea $109000-1296,a4
    moveq #17,d1

copy_preview_rain:
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    move.l (a3)+,(a4)+
    dbra d1,copy_preview_rain

same_preview:
    lea $109000,a5
    cmpi.w #50,FLASH(a0)
    bcs end_strip
    lea $107000+50,a3
    cmpi.w #50,d7
    beq strip_preview
    lea $107000+46,a3

strip_preview:
    lea -72(a5),a4
    moveq #35,d1

strip_high:
    move.w (a3)+,d2
    bmi without_strip
    clr.l $106de0
    move.w d2,(a4)

without_strip:
    addq.w #2,a4
    dbra d1,strip_high

end_strip:
    cmpi.w #$240,RESERVED(a0)
    bne grain_preview
    move.w TONE_NEXT(a0),d5
    subq.w #2,d5

grain_preview:
    mulu #18,d5
    ori.w #32768,d5
    move.l a0,d2
    addi.l #$8000,d2
    move.l d2,a0
    lea LUT_RAIN,a2
    lea GAIN_RAIN,a3
    lea TONES_GRAINS,a4
    move.l #CLEARED_GRAINS,d4
    move.l #LIST_GRAINS+16,d3
    moveq #15,d7
    moveq #0,d6

grain:
    move.w (a0),d0
    cmpi.w #2,d0
    bcs after_grain
    move.w 4(a0),d1
    cmpi.w #-21,d1
    blt after_grain
    lsl.w #2,d0
    lea GRAINS,a1
    move.l (a1,d0.w),a1
    move.w 8(a1),d2
    add.w d6,d2
    cmpi.w #56,d2
    bcc end_list
    addq.w #1,d2
    move.w d2,d6
    move.l a0,-(a7)
    move.w 2(a0),d0
    addi.w #21,d1
    mulu #200,d1
    add.w d0,d1
    add.w d0,d1
    addi.w #84,d1
    move.w d1,-(a7)
    add.w LIST_GRAINS+4,d0
    lsl.w #7,d0
    move.w #489,d1
    sub.w 4(a0),d1
    lsl.w #7,d1
    addq.w #1,d1
    move.l d3,a0
    move.w 8(a1),d2
    adda.w #10,a1

chains_grain:
    move.w d0,(a0)+
    move.w d1,(a0)+
    move.w (a1)+,(a0)+
    dbra d2,chains_grain
    move.l a0,d3
    move.l 2(a7),a0
    move.w (a0),d0
    lsl.w #2,d0
    lea GRAINS,a1
    move.l (a1,d0.w),a1
    move.l d4,a0
    move.w (a7),(a0)+
    move.l 4(a1),(a0)+
    move.l a0,d4
    move.l #grain_trace,-(a7)
    move.l (a1),-(a7)
    move.l LIST_GRAINS+6,a1
    lea SUMS_GRAINS,a0
    adda.w 8(a7),a0
    adda.w 8(a7),a1
    rts

grain_trace:
    addq.w #2,a7
    move.l (a7)+,a0

after_grain:
    addq.w #6,a0
    dbra d7,grain

end_list:
    move.w d6,LIST_GRAINS+2
    move.l d4,a1
    move.w #-1,(a1)
    lea CLEARED_GRAINS,a1
    moveq #0,d7

remove_grain:
    move.w (a1)+,d1
    bmi end_grains
    lea SUMS_GRAINS,a0
    adda.w d1,a0
    move.l (a1)+,a2
    jsr (a2)
    bra remove_grain

end_grains:
    rts

show_grains:
    move.w LIST_GRAINS,d5
    move.w LIST_GRAINS+2,d6
    move.w LIST_GRAINS+10,d7
    move.w d6,LIST_GRAINS+10
    clr.w LIST_GRAINS+2
    move.w #1,INC
    lea DATA,a2
    move.w d5,d0
    addi.w #$8200,d0
    move.w d0,ADDR
    sub.w d6,d7
    move.w d6,d4
    beq extinguish_grains
    lea LIST_GRAINS+16,a0
    subq.w #1,d4

grains_vertical:
    move.w 2(a0),(a2)
    addq.w #6,a0
    dbra d4,grains_vertical

extinguish_grains:
    tst.w d7
    ble grains_horizontal
    subq.w #1,d7
    moveq #0,d1

grains_renderings:
    move.w d1,(a2)
    dbra d7,grains_renderings

grains_horizontal:
    tst.w d6
    beq grain_released
    addi.w #$200,d0
    move.w d0,ADDR
    lea LIST_GRAINS+16,a0
    subq.w #1,d6
    move.w d6,d4

grains_xcoord:
    move.w (a0),(a2)
    addq.w #6,a0
    dbra d4,grains_xcoord
    lea PALETTES_RAIN,a3
    lea LIST_GRAINS+20,a0
    lea TONES_GRAINS,a1
    lea $400000,a4
    lea ADDR,a5
    lsl.w #6,d5

grains_display:
    move.w d5,(a5)
    move.w (a0),(a2)
    addq.w #6,a0
    move.w (a3)+,d0
    move.w d0,(a2)
    lsr.w #3,d0
    andi.w #$1fe0,d0
    lea (a4,d0.w),a5
    move.l (a1)+,(a5)+
    move.l (a1)+,(a5)+
    move.l (a1)+,(a5)+
    move.l (a1)+,(a5)+
    move.l (a1)+,(a5)+
    move.l (a1)+,(a5)+
    move.l (a1)+,(a5)+
    move.l (a1)+,(a5)+
    lea ADDR,a5
    addi.w #64,d5
    dbra d6,grains_display
    move.w #32,INC
    rts

grain_released:
    move.w #32,INC
    jmp render_fall
