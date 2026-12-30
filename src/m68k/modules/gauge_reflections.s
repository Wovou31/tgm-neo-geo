; Unrolled palette updates for both item gauges.

reflection_gauges:
    tst.w LIGHT
    beq end_gauges
    move.w AXIS_WAVE,d3
    lea DIST1,a2
    move.w #736,d1
    jsr point_gauge_1
    beq reflection_end_1_0
    lea 4194592,a0
    tst.w d3
    beq gauge_1_0_0
    cmpi.w #1,d3
    beq gauge_1_0_1

gauge_1_0_2:
    mulu #64,d0
    lea BLUE_MVS,a1
    adda.w d0,a1
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_0_pair_5
    addq.w #2,d1

gauge_1_0_pair_5:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_0_pair_6
    addq.w #2,d1

gauge_1_0_pair_6:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    bra reflection_end_1_0

gauge_1_0_1:
    mulu #32,d0
    lea GREEN_MVS,a1
    adda.w d0,a1
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    bra reflection_end_1_0

gauge_1_0_0:
    mulu #160,d0
    lea RED_MVS,a1
    adda.w d0,a1
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)

reflection_end_1_0:
    lea -20(a2),a2
    move.w #724,d1
    jsr point_gauge_1
    beq reflection_end_1_1
    lea 4194784,a0
    tst.w d3
    beq gauge_1_1_0
    cmpi.w #1,d3
    beq gauge_1_1_1

gauge_1_1_2:
    mulu #64,d0
    lea BLUE_MVS,a1
    adda.w d0,a1
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_1_pair_7
    addq.w #2,d1

gauge_1_1_pair_7:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_1_pair_8
    addq.w #2,d1

gauge_1_1_pair_8:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_1_pair_9
    addq.w #2,d1

gauge_1_1_pair_9:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_1_pair_10
    addq.w #2,d1

gauge_1_1_pair_10:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    bra reflection_end_1_1

gauge_1_1_1:
    mulu #32,d0
    lea GREEN_MVS,a1
    adda.w d0,a1
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    bra reflection_end_1_1

gauge_1_1_0:
    mulu #160,d0
    lea RED_MVS,a1
    adda.w d0,a1
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)

reflection_end_1_1:
    lea -20(a2),a2
    move.w #686,d1
    jsr point_gauge_1
    beq reflection_end_1_2
    lea 4194624,a0
    tst.w d3
    beq gauge_1_2_0
    cmpi.w #1,d3
    beq gauge_1_2_1

gauge_1_2_2:
    mulu #64,d0
    lea BLUE_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_1
    addq.w #2,d1

gauge_1_2_pair_1:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_2
    addq.w #2,d1

gauge_1_2_pair_2:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_3
    addq.w #2,d1

gauge_1_2_pair_3:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_4
    addq.w #2,d1

gauge_1_2_pair_4:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_5
    addq.w #2,d1

gauge_1_2_pair_5:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_6
    addq.w #2,d1

gauge_1_2_pair_6:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_7
    addq.w #2,d1

gauge_1_2_pair_7:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_8
    addq.w #2,d1

gauge_1_2_pair_8:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_9
    addq.w #2,d1

gauge_1_2_pair_9:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_10
    addq.w #2,d1

gauge_1_2_pair_10:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_11
    addq.w #2,d1

gauge_1_2_pair_11:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_12
    addq.w #2,d1

gauge_1_2_pair_12:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_2_pair_13
    addq.w #2,d1

gauge_1_2_pair_13:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    bra reflection_end_1_2

gauge_1_2_1:
    mulu #32,d0
    lea GREEN_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    bra reflection_end_1_2

gauge_1_2_0:
    mulu #160,d0
    lea RED_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)

reflection_end_1_2:
    lea -20(a2),a2
    move.w #636,d1
    jsr point_gauge_1
    beq reflection_end_1_3
    lea 4194656,a0
    tst.w d3
    beq gauge_1_3_0
    cmpi.w #1,d3
    beq gauge_1_3_1

gauge_1_3_2:
    mulu #64,d0
    lea BLUE_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_1
    addq.w #2,d1

gauge_1_3_pair_1:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_2
    addq.w #2,d1

gauge_1_3_pair_2:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_3
    addq.w #2,d1

gauge_1_3_pair_3:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_4
    addq.w #2,d1

gauge_1_3_pair_4:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_5
    addq.w #2,d1

gauge_1_3_pair_5:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_6
    addq.w #2,d1

gauge_1_3_pair_6:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_7
    addq.w #2,d1

gauge_1_3_pair_7:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_8
    addq.w #2,d1

gauge_1_3_pair_8:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_9
    addq.w #2,d1

gauge_1_3_pair_9:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_10
    addq.w #2,d1

gauge_1_3_pair_10:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_11
    addq.w #2,d1

gauge_1_3_pair_11:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_12
    addq.w #2,d1

gauge_1_3_pair_12:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_1_3_pair_13
    addq.w #2,d1

gauge_1_3_pair_13:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    bra reflection_end_1_3

gauge_1_3_1:
    mulu #32,d0
    lea GREEN_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    bra reflection_end_1_3

gauge_1_3_0:
    mulu #160,d0
    lea RED_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)

reflection_end_1_3:
    move.w AXIS_RIGHT,d3
    lea -20(a2),a2
    move.w #736,d1
    jsr point_gauge_2
    beq reflection_end_2_0
    lea 4194720,a0
    tst.w d3
    beq gauge_2_0_0
    cmpi.w #1,d3
    beq gauge_2_0_1

gauge_2_0_2:
    mulu #64,d0
    lea BLUE_MVS,a1
    adda.w d0,a1
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_0_pair_5
    addq.w #2,d1

gauge_2_0_pair_5:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_0_pair_6
    addq.w #2,d1

gauge_2_0_pair_6:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    bra reflection_end_2_0

gauge_2_0_1:
    mulu #32,d0
    lea GREEN_MVS,a1
    adda.w d0,a1
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    bra reflection_end_2_0

gauge_2_0_0:
    mulu #160,d0
    lea RED_MVS,a1
    adda.w d0,a1
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)

reflection_end_2_0:
    lea -20(a2),a2
    move.w #724,d1
    jsr point_gauge_2
    beq reflection_end_2_1
    lea 4194784,a0
    tst.w d3
    beq gauge_2_1_0
    cmpi.w #1,d3
    beq gauge_2_1_1

gauge_2_1_2:
    mulu #64,d0
    lea BLUE_MVS,a1
    adda.w d0,a1
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_1_pair_11
    addq.w #2,d1

gauge_2_1_pair_11:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_1_pair_12
    addq.w #2,d1

gauge_2_1_pair_12:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 28(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_1_pair_14
    addq.w #2,d1

gauge_2_1_pair_14:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,28(a0)
    move.w 30(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_1_pair_15
    addq.w #2,d1

gauge_2_1_pair_15:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,30(a0)
    bra reflection_end_2_1

gauge_2_1_1:
    mulu #32,d0
    lea GREEN_MVS,a1
    adda.w d0,a1
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 28(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,28(a0)
    move.w 30(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,30(a0)
    bra reflection_end_2_1

gauge_2_1_0:
    mulu #160,d0
    lea RED_MVS,a1
    adda.w d0,a1
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 28(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,28(a0)
    move.w 30(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,30(a0)

reflection_end_2_1:
    lea -20(a2),a2
    move.w #686,d1
    jsr point_gauge_2
    beq reflection_end_2_2
    lea 4194688,a0
    tst.w d3
    beq gauge_2_2_0
    cmpi.w #1,d3
    beq gauge_2_2_1

gauge_2_2_2:
    mulu #64,d0
    lea BLUE_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_1
    addq.w #2,d1

gauge_2_2_pair_1:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_2
    addq.w #2,d1

gauge_2_2_pair_2:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_3
    addq.w #2,d1

gauge_2_2_pair_3:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_4
    addq.w #2,d1

gauge_2_2_pair_4:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_5
    addq.w #2,d1

gauge_2_2_pair_5:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_6
    addq.w #2,d1

gauge_2_2_pair_6:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_7
    addq.w #2,d1

gauge_2_2_pair_7:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_8
    addq.w #2,d1

gauge_2_2_pair_8:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_9
    addq.w #2,d1

gauge_2_2_pair_9:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_10
    addq.w #2,d1

gauge_2_2_pair_10:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_11
    addq.w #2,d1

gauge_2_2_pair_11:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_12
    addq.w #2,d1

gauge_2_2_pair_12:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_2_pair_13
    addq.w #2,d1

gauge_2_2_pair_13:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    bra reflection_end_2_2

gauge_2_2_1:
    mulu #32,d0
    lea GREEN_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    bra reflection_end_2_2

gauge_2_2_0:
    mulu #160,d0
    lea RED_MVS,a1
    adda.w d0,a1
    move.w 2(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,2(a0)
    move.w 4(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,4(a0)
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)

reflection_end_2_2:
    lea -20(a2),a2
    move.w #636,d1
    jsr point_gauge_2
    beq reflection_end_2_3
    lea 4194304,a0
    tst.w d3
    beq gauge_2_3_0
    cmpi.w #1,d3
    beq gauge_2_3_1

gauge_2_3_2:
    mulu #64,d0
    lea BLUE_MVS,a1
    adda.w d0,a1
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_3
    addq.w #2,d1

gauge_2_3_pair_3:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_4
    addq.w #2,d1

gauge_2_3_pair_4:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_5
    addq.w #2,d1

gauge_2_3_pair_5:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_6
    addq.w #2,d1

gauge_2_3_pair_6:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_7
    addq.w #2,d1

gauge_2_3_pair_7:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_8
    addq.w #2,d1

gauge_2_3_pair_8:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_9
    addq.w #2,d1

gauge_2_3_pair_9:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_10
    addq.w #2,d1

gauge_2_3_pair_10:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_11
    addq.w #2,d1

gauge_2_3_pair_11:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_12
    addq.w #2,d1

gauge_2_3_pair_12:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_13
    addq.w #2,d1

gauge_2_3_pair_13:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    move.w 28(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_14
    addq.w #2,d1

gauge_2_3_pair_14:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,28(a0)
    move.w 30(a0),d0
    move.w d0,d1
    andi.w #15,d1
    lsl.w #2,d1
    btst #12,d0
    beq gauge_2_3_pair_15
    addq.w #2,d1

gauge_2_3_pair_15:
    andi.w #$eff0,d0
    or.w (a1,d1.w),d0
    move.w d0,30(a0)
    bra reflection_end_2_3

gauge_2_3_1:
    mulu #32,d0
    lea GREEN_MVS,a1
    adda.w d0,a1
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    move.w 28(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,28(a0)
    move.w 30(a0),d0
    move.w d0,d1
    andi.w #$20f0,d1
    lsr.w #3,d1
    andi.w #$df0f,d0
    or.w (a1,d1.w),d0
    move.w d0,30(a0)
    bra reflection_end_2_3

gauge_2_3_0:
    mulu #160,d0
    lea RED_MVS,a1
    adda.w d0,a1
    move.w 6(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,6(a0)
    move.w 8(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,8(a0)
    move.w 10(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,10(a0)
    move.w 12(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,12(a0)
    move.w 14(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,14(a0)
    move.w 16(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,16(a0)
    move.w 18(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,18(a0)
    move.w 20(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,20(a0)
    move.w 22(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,22(a0)
    move.w 24(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,24(a0)
    move.w 26(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,26(a0)
    move.w 28(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,28(a0)
    move.w 30(a0),d0
    move.w d0,d1
    andi.w #$4f00,d1
    lsr.w #7,d1
    andi.w #$b0ff,d0
    or.w (a1,d1.w),d0
    move.w d0,30(a0)

reflection_end_2_3:
end_gauges:
    rts
