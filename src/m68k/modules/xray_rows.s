; Emit sprite rows for the visible X-RAY cells.

jsr occupancy_visible
    move.w MARK(a5),d2
    lea ROW+642(a5),a0
    lea 288000,a6
    tst.w d5
    bmi rx_left
    lea 288800,a6

rx_left:
    moveq #19,d6

rx_line:
    move.l a0,a3
    adda.w d5,a3
    move.w 0(a0),d0
    beq rx0_hollow
    tst.b d0
    bne rx0_full
    moveq #0,d0
    tst.b 0(a3)
    beq rx0_hollow
    tst.b 1(a3)
    beq rx0_hollow
    tst.b -32(a0)
    bne rx0_choice
    tst.b -31(a0)
    beq rx0_choice
    moveq #8,d0
    bra rx0_choice

rx0_hollow:
    tst.b 33(a3)
    beq rx0_2
    addq.w #2,d0

rx0_2:
    tst.b -31(a3)
    beq rx0_4
    addq.w #4,d0

rx0_4:
    tst.b -31(a0)
    beq rx0_8
    addq.w #8,d0

rx0_8:
    tst.b 33(a0)
    beq rx0_16
    ori.w #16,d0

rx0_16:
    tst.b 1(a3)
    beq rx0_32
    ori.w #32,d0

rx0_32:
rx0_choice:
    move.l 0(a1),a5
    move.w (a5,d0.w),0(a4)
    move.w 64(a5),2(a4)
    bra rx0_continue

rx0_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx0_simple
    move.l 0(a2),a5
    jsr xray_pattern
    move.l d0,0(a4)
    bra rx0_continue

rx0_simple:
    move.l 0(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),0(a4)

rx0_continue:
    btst d6,d1
    bne rx_occupied
    move.l 80(a6),80(a4)
    move.l 160(a6),160(a4)
    move.l 240(a6),240(a4)
    move.l 320(a6),320(a4)
    move.l 400(a6),400(a4)
    move.l 480(a6),480(a4)
    move.l 560(a6),560(a4)
    move.l 640(a6),640(a4)
    bra rx_edge

rx_occupied:
    move.w 2(a0),d0
    beq rx1_hollow
    tst.b d0
    bne rx1_full
    moveq #0,d0
    tst.b 2(a3)
    beq rx1_hollow
    tst.b 3(a3)
    beq rx1_hollow
    tst.b -30(a0)
    bne rx1_choice
    tst.b -29(a0)
    beq rx1_choice
    moveq #8,d0
    bra rx1_choice

rx1_hollow:
    tst.b 35(a3)
    beq rx1_2
    addq.w #2,d0

rx1_2:
    tst.b -29(a3)
    beq rx1_4
    addq.w #4,d0

rx1_4:
    tst.b -29(a0)
    beq rx1_8
    addq.w #8,d0

rx1_8:
    tst.b 35(a0)
    beq rx1_16
    ori.w #16,d0

rx1_16:
    tst.b 3(a3)
    beq rx1_32
    ori.w #32,d0

rx1_32:
rx1_choice:
    move.l 80(a1),a5
    move.w (a5,d0.w),80(a4)
    move.w 64(a5),82(a4)
    bra rx1_continue

rx1_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx1_simple
    move.l 80(a2),a5
    jsr xray_pattern
    move.l d0,80(a4)
    bra rx1_continue

rx1_simple:
    move.l 80(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),80(a4)

rx1_continue:
    move.w 4(a0),d0
    beq rx2_hollow
    tst.b d0
    bne rx2_full
    moveq #0,d0
    tst.b 4(a3)
    beq rx2_hollow
    tst.b 5(a3)
    beq rx2_hollow
    tst.b -28(a0)
    bne rx2_choice
    tst.b -27(a0)
    beq rx2_choice
    moveq #8,d0
    bra rx2_choice

rx2_hollow:
    tst.b 37(a3)
    beq rx2_2
    addq.w #2,d0

rx2_2:
    tst.b -27(a3)
    beq rx2_4
    addq.w #4,d0

rx2_4:
    tst.b -27(a0)
    beq rx2_8
    addq.w #8,d0

rx2_8:
    tst.b 37(a0)
    beq rx2_16
    ori.w #16,d0

rx2_16:
    tst.b 5(a3)
    beq rx2_32
    ori.w #32,d0

rx2_32:
rx2_choice:
    move.l 160(a1),a5
    move.w (a5,d0.w),160(a4)
    move.w 64(a5),162(a4)
    bra rx2_continue

rx2_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx2_simple
    move.l 160(a2),a5
    jsr xray_pattern
    move.l d0,160(a4)
    bra rx2_continue

rx2_simple:
    move.l 160(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),160(a4)

rx2_continue:
    move.w 6(a0),d0
    beq rx3_hollow
    tst.b d0
    bne rx3_full
    moveq #0,d0
    tst.b 6(a3)
    beq rx3_hollow
    tst.b 7(a3)
    beq rx3_hollow
    tst.b -26(a0)
    bne rx3_choice
    tst.b -25(a0)
    beq rx3_choice
    moveq #8,d0
    bra rx3_choice

rx3_hollow:
    tst.b 39(a3)
    beq rx3_2
    addq.w #2,d0

rx3_2:
    tst.b -25(a3)
    beq rx3_4
    addq.w #4,d0

rx3_4:
    tst.b -25(a0)
    beq rx3_8
    addq.w #8,d0

rx3_8:
    tst.b 39(a0)
    beq rx3_16
    ori.w #16,d0

rx3_16:
    tst.b 7(a3)
    beq rx3_32
    ori.w #32,d0

rx3_32:
rx3_choice:
    move.l 240(a1),a5
    move.w (a5,d0.w),240(a4)
    move.w 64(a5),242(a4)
    bra rx3_continue

rx3_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx3_simple
    move.l 240(a2),a5
    jsr xray_pattern
    move.l d0,240(a4)
    bra rx3_continue

rx3_simple:
    move.l 240(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),240(a4)

rx3_continue:
    move.w 8(a0),d0
    beq rx4_hollow
    tst.b d0
    bne rx4_full
    moveq #0,d0
    tst.b 8(a3)
    beq rx4_hollow
    tst.b 9(a3)
    beq rx4_hollow
    tst.b -24(a0)
    bne rx4_choice
    tst.b -23(a0)
    beq rx4_choice
    moveq #8,d0
    bra rx4_choice

rx4_hollow:
    tst.b 41(a3)
    beq rx4_2
    addq.w #2,d0

rx4_2:
    tst.b -23(a3)
    beq rx4_4
    addq.w #4,d0

rx4_4:
    tst.b -23(a0)
    beq rx4_8
    addq.w #8,d0

rx4_8:
    tst.b 41(a0)
    beq rx4_16
    ori.w #16,d0

rx4_16:
    tst.b 9(a3)
    beq rx4_32
    ori.w #32,d0

rx4_32:
rx4_choice:
    move.l 320(a1),a5
    move.w (a5,d0.w),320(a4)
    move.w 64(a5),322(a4)
    bra rx4_continue

rx4_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx4_simple
    move.l 320(a2),a5
    jsr xray_pattern
    move.l d0,320(a4)
    bra rx4_continue

rx4_simple:
    move.l 320(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),320(a4)

rx4_continue:
    move.w 10(a0),d0
    beq rx5_hollow
    tst.b d0
    bne rx5_full
    moveq #0,d0
    tst.b 10(a3)
    beq rx5_hollow
    tst.b 11(a3)
    beq rx5_hollow
    tst.b -22(a0)
    bne rx5_choice
    tst.b -21(a0)
    beq rx5_choice
    moveq #8,d0
    bra rx5_choice

rx5_hollow:
    tst.b 43(a3)
    beq rx5_2
    addq.w #2,d0

rx5_2:
    tst.b -21(a3)
    beq rx5_4
    addq.w #4,d0

rx5_4:
    tst.b -21(a0)
    beq rx5_8
    addq.w #8,d0

rx5_8:
    tst.b 43(a0)
    beq rx5_16
    ori.w #16,d0

rx5_16:
    tst.b 11(a3)
    beq rx5_32
    ori.w #32,d0

rx5_32:
rx5_choice:
    move.l 400(a1),a5
    move.w (a5,d0.w),400(a4)
    move.w 64(a5),402(a4)
    bra rx5_continue

rx5_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx5_simple
    move.l 400(a2),a5
    jsr xray_pattern
    move.l d0,400(a4)
    bra rx5_continue

rx5_simple:
    move.l 400(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),400(a4)

rx5_continue:
    move.w 12(a0),d0
    beq rx6_hollow
    tst.b d0
    bne rx6_full
    moveq #0,d0
    tst.b 12(a3)
    beq rx6_hollow
    tst.b 13(a3)
    beq rx6_hollow
    tst.b -20(a0)
    bne rx6_choice
    tst.b -19(a0)
    beq rx6_choice
    moveq #8,d0
    bra rx6_choice

rx6_hollow:
    tst.b 45(a3)
    beq rx6_2
    addq.w #2,d0

rx6_2:
    tst.b -19(a3)
    beq rx6_4
    addq.w #4,d0

rx6_4:
    tst.b -19(a0)
    beq rx6_8
    addq.w #8,d0

rx6_8:
    tst.b 45(a0)
    beq rx6_16
    ori.w #16,d0

rx6_16:
    tst.b 13(a3)
    beq rx6_32
    ori.w #32,d0

rx6_32:
rx6_choice:
    move.l 480(a1),a5
    move.w (a5,d0.w),480(a4)
    move.w 64(a5),482(a4)
    bra rx6_continue

rx6_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx6_simple
    move.l 480(a2),a5
    jsr xray_pattern
    move.l d0,480(a4)
    bra rx6_continue

rx6_simple:
    move.l 480(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),480(a4)

rx6_continue:
    move.w 14(a0),d0
    beq rx7_hollow
    tst.b d0
    bne rx7_full
    moveq #0,d0
    tst.b 14(a3)
    beq rx7_hollow
    tst.b 15(a3)
    beq rx7_hollow
    tst.b -18(a0)
    bne rx7_choice
    tst.b -17(a0)
    beq rx7_choice
    moveq #8,d0
    bra rx7_choice

rx7_hollow:
    tst.b 47(a3)
    beq rx7_2
    addq.w #2,d0

rx7_2:
    tst.b -17(a3)
    beq rx7_4
    addq.w #4,d0

rx7_4:
    tst.b -17(a0)
    beq rx7_8
    addq.w #8,d0

rx7_8:
    tst.b 47(a0)
    beq rx7_16
    ori.w #16,d0

rx7_16:
    tst.b 15(a3)
    beq rx7_32
    ori.w #32,d0

rx7_32:
rx7_choice:
    move.l 560(a1),a5
    move.w (a5,d0.w),560(a4)
    move.w 64(a5),562(a4)
    bra rx7_continue

rx7_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx7_simple
    move.l 560(a2),a5
    jsr xray_pattern
    move.l d0,560(a4)
    bra rx7_continue

rx7_simple:
    move.l 560(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),560(a4)

rx7_continue:
    move.w 16(a0),d0
    beq rx8_hollow
    tst.b d0
    bne rx8_full
    moveq #0,d0
    tst.b 16(a3)
    beq rx8_hollow
    tst.b 17(a3)
    beq rx8_hollow
    tst.b -16(a0)
    bne rx8_choice
    tst.b -15(a0)
    beq rx8_choice
    moveq #8,d0
    bra rx8_choice

rx8_hollow:
    tst.b 49(a3)
    beq rx8_2
    addq.w #2,d0

rx8_2:
    tst.b -15(a3)
    beq rx8_4
    addq.w #4,d0

rx8_4:
    tst.b -15(a0)
    beq rx8_8
    addq.w #8,d0

rx8_8:
    tst.b 49(a0)
    beq rx8_16
    ori.w #16,d0

rx8_16:
    tst.b 17(a3)
    beq rx8_32
    ori.w #32,d0

rx8_32:
rx8_choice:
    move.l 640(a1),a5
    move.w (a5,d0.w),640(a4)
    move.w 64(a5),642(a4)
    bra rx8_continue

rx8_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx8_simple
    move.l 640(a2),a5
    jsr xray_pattern
    move.l d0,640(a4)
    bra rx8_continue

rx8_simple:
    move.l 640(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),640(a4)

rx8_continue:
rx_edge:
    move.w 18(a0),d0
    beq rx9_hollow
    tst.b d0
    bne rx9_full
    moveq #0,d0
    tst.b 18(a3)
    beq rx9_hollow
    tst.b 19(a3)
    beq rx9_hollow
    tst.b -14(a0)
    bne rx9_choice
    tst.b -13(a0)
    beq rx9_choice
    moveq #8,d0
    bra rx9_choice

rx9_hollow:
    tst.b 51(a3)
    beq rx9_2
    addq.w #2,d0

rx9_2:
    tst.b -13(a3)
    beq rx9_4
    addq.w #4,d0

rx9_4:
    tst.b -13(a0)
    beq rx9_8
    addq.w #8,d0

rx9_8:
    tst.b 51(a0)
    beq rx9_16
    ori.w #16,d0

rx9_16:
    tst.b 19(a3)
    beq rx9_32
    ori.w #32,d0

rx9_32:
rx9_choice:
    move.l 720(a1),a5
    move.w (a5,d0.w),720(a4)
    move.w 64(a5),722(a4)
    bra rx9_continue

rx9_full:
    andi.w #4095,d0
    cmpi.w #8,d0
    bls rx9_simple
    move.l 720(a2),a5
    jsr xray_pattern
    move.l d0,720(a4)
    bra rx9_continue

rx9_simple:
    move.l 720(a2),a5
    lsl.w #2,d0
    move.l (a5,d0.w),720(a4)

rx9_continue:
    adda.w #-32,a0
    moveq #40,d0
    btst #0,d6
    bne rx_advance
    moveq #-36,d0

rx_advance:
    adda.w d0,a1
    adda.w d0,a2
    adda.w d0,a4
    adda.w d0,a6
    dbra d6,rx_line
    rts
