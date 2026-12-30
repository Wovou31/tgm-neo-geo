; Unrolled sprite transfers for an unprojected field.

jsr occupancy_linear
    lea ROW+642(a5),a0
    moveq #19,d6
    move.l #14*256,d2
    tst.w d5
    beq rendering0_loop
    lea 403456,a6
    cmpi.w #30,d5
    beq rendering1_loop
    lea 404256,a6
    bra rendering2_loop

rendering0_loop:
    btst d6,d1
    bne rendering0_full
    move.l d2,0(a4)
    move.l d2,80(a4)
    move.l d2,160(a4)
    move.l d2,240(a4)
    move.l d2,320(a4)
    move.l d2,400(a4)
    move.l d2,480(a4)
    move.l d2,560(a4)
    move.l d2,640(a4)
    move.l d2,720(a4)
    bra rendering0_advance

rendering0_full:
    move.w 0(a0),d0
    bne rendering0_0_solid
    tst.b 32(a0)
    bne rendering0_0_empty
    move.l d2,0(a4)
    bra rendering0_0_next

rendering0_0_empty:
    tst.b 32(a0)
    beq rendering0_0_index
    ori.w #32,d0
    bra rendering0_0_index

rendering0_0_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_0_detail
    tst.b 32(a0)
    bne rendering0_0_index
    ori.w #32,d0

rendering0_0_index:
    move.l 0(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),0(a4)
    bra rendering0_0_next

rendering0_0_detail:
    move.l 0(a2),a3
    jsr cell_complete

rendering0_0_return:
    adda.w #-4,a4

rendering0_0_next:
    move.w 2(a0),d0
    bne rendering0_1_solid
    move.b 0(a0),d3
    or.b 34(a0),d3
    bne rendering0_1_empty
    move.l d2,80(a4)
    bra rendering0_1_next

rendering0_1_empty:
    tst.b 0(a0)
    beq rendering0_1_top_empty
    ori.w #16,d0

rendering0_1_top_empty:
    tst.b 34(a0)
    beq rendering0_1_index
    ori.w #32,d0
    bra rendering0_1_index

rendering0_1_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_1_detail
    tst.b 0(a0)
    bne rendering0_1_top
    ori.w #16,d0

rendering0_1_top:
    tst.b 34(a0)
    bne rendering0_1_index
    ori.w #32,d0

rendering0_1_index:
    move.l 80(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),80(a4)
    bra rendering0_1_next

rendering0_1_detail:
    adda.w #2,a0
    adda.w #80,a4
    move.l 80(a2),a3
    jsr cell_complete

rendering0_1_return:
    adda.w #-84,a4
    adda.w #-2,a0

rendering0_1_next:
    move.w 4(a0),d0
    bne rendering0_2_solid
    move.b 2(a0),d3
    or.b 36(a0),d3
    bne rendering0_2_empty
    move.l d2,160(a4)
    bra rendering0_2_next

rendering0_2_empty:
    tst.b 2(a0)
    beq rendering0_2_top_empty
    ori.w #16,d0

rendering0_2_top_empty:
    tst.b 36(a0)
    beq rendering0_2_index
    ori.w #32,d0
    bra rendering0_2_index

rendering0_2_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_2_detail
    tst.b 2(a0)
    bne rendering0_2_top
    ori.w #16,d0

rendering0_2_top:
    tst.b 36(a0)
    bne rendering0_2_index
    ori.w #32,d0

rendering0_2_index:
    move.l 160(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),160(a4)
    bra rendering0_2_next

rendering0_2_detail:
    adda.w #4,a0
    adda.w #160,a4
    move.l 160(a2),a3
    jsr cell_complete

rendering0_2_return:
    adda.w #-164,a4
    adda.w #-4,a0

rendering0_2_next:
    move.w 6(a0),d0
    bne rendering0_3_solid
    move.b 4(a0),d3
    or.b 38(a0),d3
    bne rendering0_3_empty
    move.l d2,240(a4)
    bra rendering0_3_next

rendering0_3_empty:
    tst.b 4(a0)
    beq rendering0_3_top_empty
    ori.w #16,d0

rendering0_3_top_empty:
    tst.b 38(a0)
    beq rendering0_3_index
    ori.w #32,d0
    bra rendering0_3_index

rendering0_3_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_3_detail
    tst.b 4(a0)
    bne rendering0_3_top
    ori.w #16,d0

rendering0_3_top:
    tst.b 38(a0)
    bne rendering0_3_index
    ori.w #32,d0

rendering0_3_index:
    move.l 240(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),240(a4)
    bra rendering0_3_next

rendering0_3_detail:
    adda.w #6,a0
    adda.w #240,a4
    move.l 240(a2),a3
    jsr cell_complete

rendering0_3_return:
    adda.w #-244,a4
    adda.w #-6,a0

rendering0_3_next:
    move.w 8(a0),d0
    bne rendering0_4_solid
    move.b 6(a0),d3
    or.b 40(a0),d3
    bne rendering0_4_empty
    move.l d2,320(a4)
    bra rendering0_4_next

rendering0_4_empty:
    tst.b 6(a0)
    beq rendering0_4_top_empty
    ori.w #16,d0

rendering0_4_top_empty:
    tst.b 40(a0)
    beq rendering0_4_index
    ori.w #32,d0
    bra rendering0_4_index

rendering0_4_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_4_detail
    tst.b 6(a0)
    bne rendering0_4_top
    ori.w #16,d0

rendering0_4_top:
    tst.b 40(a0)
    bne rendering0_4_index
    ori.w #32,d0

rendering0_4_index:
    move.l 320(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),320(a4)
    bra rendering0_4_next

rendering0_4_detail:
    adda.w #8,a0
    adda.w #320,a4
    move.l 320(a2),a3
    jsr cell_complete

rendering0_4_return:
    adda.w #-324,a4
    adda.w #-8,a0

rendering0_4_next:
    move.w 10(a0),d0
    bne rendering0_5_solid
    move.b 8(a0),d3
    or.b 42(a0),d3
    bne rendering0_5_empty
    move.l d2,400(a4)
    bra rendering0_5_next

rendering0_5_empty:
    tst.b 8(a0)
    beq rendering0_5_top_empty
    ori.w #16,d0

rendering0_5_top_empty:
    tst.b 42(a0)
    beq rendering0_5_index
    ori.w #32,d0
    bra rendering0_5_index

rendering0_5_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_5_detail
    tst.b 8(a0)
    bne rendering0_5_top
    ori.w #16,d0

rendering0_5_top:
    tst.b 42(a0)
    bne rendering0_5_index
    ori.w #32,d0

rendering0_5_index:
    move.l 400(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),400(a4)
    bra rendering0_5_next

rendering0_5_detail:
    adda.w #10,a0
    adda.w #400,a4
    move.l 400(a2),a3
    jsr cell_complete

rendering0_5_return:
    adda.w #-404,a4
    adda.w #-10,a0

rendering0_5_next:
    move.w 12(a0),d0
    bne rendering0_6_solid
    move.b 10(a0),d3
    or.b 44(a0),d3
    bne rendering0_6_empty
    move.l d2,480(a4)
    bra rendering0_6_next

rendering0_6_empty:
    tst.b 10(a0)
    beq rendering0_6_top_empty
    ori.w #16,d0

rendering0_6_top_empty:
    tst.b 44(a0)
    beq rendering0_6_index
    ori.w #32,d0
    bra rendering0_6_index

rendering0_6_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_6_detail
    tst.b 10(a0)
    bne rendering0_6_top
    ori.w #16,d0

rendering0_6_top:
    tst.b 44(a0)
    bne rendering0_6_index
    ori.w #32,d0

rendering0_6_index:
    move.l 480(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),480(a4)
    bra rendering0_6_next

rendering0_6_detail:
    adda.w #12,a0
    adda.w #480,a4
    move.l 480(a2),a3
    jsr cell_complete

rendering0_6_return:
    adda.w #-484,a4
    adda.w #-12,a0

rendering0_6_next:
    move.w 14(a0),d0
    bne rendering0_7_solid
    move.b 12(a0),d3
    or.b 46(a0),d3
    bne rendering0_7_empty
    move.l d2,560(a4)
    bra rendering0_7_next

rendering0_7_empty:
    tst.b 12(a0)
    beq rendering0_7_top_empty
    ori.w #16,d0

rendering0_7_top_empty:
    tst.b 46(a0)
    beq rendering0_7_index
    ori.w #32,d0
    bra rendering0_7_index

rendering0_7_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_7_detail
    tst.b 12(a0)
    bne rendering0_7_top
    ori.w #16,d0

rendering0_7_top:
    tst.b 46(a0)
    bne rendering0_7_index
    ori.w #32,d0

rendering0_7_index:
    move.l 560(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),560(a4)
    bra rendering0_7_next

rendering0_7_detail:
    adda.w #14,a0
    adda.w #560,a4
    move.l 560(a2),a3
    jsr cell_complete

rendering0_7_return:
    adda.w #-564,a4
    adda.w #-14,a0

rendering0_7_next:
    move.w 16(a0),d0
    bne rendering0_8_solid
    move.b 14(a0),d3
    or.b 48(a0),d3
    bne rendering0_8_empty
    move.l d2,640(a4)
    bra rendering0_8_next

rendering0_8_empty:
    tst.b 14(a0)
    beq rendering0_8_top_empty
    ori.w #16,d0

rendering0_8_top_empty:
    tst.b 48(a0)
    beq rendering0_8_index
    ori.w #32,d0
    bra rendering0_8_index

rendering0_8_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_8_detail
    tst.b 14(a0)
    bne rendering0_8_top
    ori.w #16,d0

rendering0_8_top:
    tst.b 48(a0)
    bne rendering0_8_index
    ori.w #32,d0

rendering0_8_index:
    move.l 640(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),640(a4)
    bra rendering0_8_next

rendering0_8_detail:
    adda.w #16,a0
    adda.w #640,a4
    move.l 640(a2),a3
    jsr cell_complete

rendering0_8_return:
    adda.w #-644,a4
    adda.w #-16,a0

rendering0_8_next:
    move.w 18(a0),d0
    bne rendering0_9_solid
    move.b 16(a0),d3
    or.b 50(a0),d3
    bne rendering0_9_empty
    move.l d2,720(a4)
    bra rendering0_9_next

rendering0_9_empty:
    tst.b 16(a0)
    beq rendering0_9_top_empty
    ori.w #16,d0

rendering0_9_top_empty:
    tst.b 50(a0)
    beq rendering0_9_index
    ori.w #32,d0
    bra rendering0_9_index

rendering0_9_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering0_9_detail
    tst.b 16(a0)
    bne rendering0_9_top
    ori.w #16,d0

rendering0_9_top:
    tst.b 50(a0)
    bne rendering0_9_index
    ori.w #32,d0

rendering0_9_index:
    move.l 720(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),720(a4)
    bra rendering0_9_next

rendering0_9_detail:
    adda.w #18,a0
    adda.w #720,a4
    move.l 720(a2),a3
    jsr cell_complete

rendering0_9_return:
    adda.w #-724,a4
    adda.w #-18,a0

rendering0_9_next:
rendering0_advance:
    adda.w #-32,a0
    moveq #40,d0
    btst #0,d6
    bne rendering0_odd
    moveq #-36,d0

rendering0_odd:
    adda.w d0,a6
    adda.w d0,a2
    adda.w d0,a4
    dbra d6,rendering0_loop
    adda.w #760,a4
    rts

rendering1_loop:
    btst d6,d1
    bne rendering1_full
    move.l 0(a6),0(a4)
    move.l 80(a6),80(a4)
    move.l 160(a6),160(a4)
    move.l 240(a6),240(a4)
    move.l 320(a6),320(a4)
    move.l 400(a6),400(a4)
    move.l 480(a6),480(a4)
    move.l 560(a6),560(a4)
    move.l 640(a6),640(a4)
    move.l 720(a6),720(a4)
    bra rendering1_advance

rendering1_full:
    move.w 0(a0),d0
    bne rendering1_0_solid
    move.w 2(a0),d3
    or.w -32(a0),d3
    or.w 32(a0),d3
    bne rendering1_0_relief
    move.l 0(a6),0(a4)
    bra rendering1_0_next

rendering1_0_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_0_detail
    tst.b 32(a0)
    bne rendering1_0_index
    ori.w #32,d0

rendering1_0_index:
    move.l 0(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),0(a4)
    bra rendering1_0_next

rendering1_0_relief:
    bsr relief_pose1
    bra rendering1_0_return

rendering1_0_detail:
    move.l 0(a2),a3
    jsr cell_complete

rendering1_0_return:
    adda.w #-4,a4

rendering1_0_next:
    move.w 2(a0),d0
    bne rendering1_1_solid
    move.w 0(a0),d3
    or.w 4(a0),d3
    andi.l #65535,d3
    or.l -32(a0),d3
    or.l 32(a0),d3
    bne rendering1_1_relief
    move.l 80(a6),80(a4)
    bra rendering1_1_next

rendering1_1_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_1_detail
    tst.b 0(a0)
    bne rendering1_1_top
    ori.w #16,d0

rendering1_1_top:
    tst.b 34(a0)
    bne rendering1_1_index
    ori.w #32,d0

rendering1_1_index:
    move.l 80(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),80(a4)
    bra rendering1_1_next

rendering1_1_relief:
    adda.w #2,a0
    adda.w #80,a4
    bsr relief_pose1
    bra rendering1_1_return

rendering1_1_detail:
    adda.w #2,a0
    adda.w #80,a4
    move.l 80(a2),a3
    jsr cell_complete

rendering1_1_return:
    adda.w #-84,a4
    adda.w #-2,a0

rendering1_1_next:
    move.w 4(a0),d0
    bne rendering1_2_solid
    move.w 2(a0),d3
    or.w 6(a0),d3
    andi.l #65535,d3
    or.l -30(a0),d3
    or.l 34(a0),d3
    bne rendering1_2_relief
    move.l 160(a6),160(a4)
    bra rendering1_2_next

rendering1_2_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_2_detail
    tst.b 2(a0)
    bne rendering1_2_top
    ori.w #16,d0

rendering1_2_top:
    tst.b 36(a0)
    bne rendering1_2_index
    ori.w #32,d0

rendering1_2_index:
    move.l 160(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),160(a4)
    bra rendering1_2_next

rendering1_2_relief:
    adda.w #4,a0
    adda.w #160,a4
    bsr relief_pose1
    bra rendering1_2_return

rendering1_2_detail:
    adda.w #4,a0
    adda.w #160,a4
    move.l 160(a2),a3
    jsr cell_complete

rendering1_2_return:
    adda.w #-164,a4
    adda.w #-4,a0

rendering1_2_next:
    move.w 6(a0),d0
    bne rendering1_3_solid
    move.w 4(a0),d3
    or.w 8(a0),d3
    andi.l #65535,d3
    or.l -28(a0),d3
    or.l 36(a0),d3
    bne rendering1_3_relief
    move.l 240(a6),240(a4)
    bra rendering1_3_next

rendering1_3_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_3_detail
    tst.b 4(a0)
    bne rendering1_3_top
    ori.w #16,d0

rendering1_3_top:
    tst.b 38(a0)
    bne rendering1_3_index
    ori.w #32,d0

rendering1_3_index:
    move.l 240(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),240(a4)
    bra rendering1_3_next

rendering1_3_relief:
    adda.w #6,a0
    adda.w #240,a4
    bsr relief_pose1
    bra rendering1_3_return

rendering1_3_detail:
    adda.w #6,a0
    adda.w #240,a4
    move.l 240(a2),a3
    jsr cell_complete

rendering1_3_return:
    adda.w #-244,a4
    adda.w #-6,a0

rendering1_3_next:
    move.w 8(a0),d0
    bne rendering1_4_solid
    move.w 6(a0),d3
    or.w 10(a0),d3
    andi.l #65535,d3
    or.l -26(a0),d3
    or.l 38(a0),d3
    bne rendering1_4_relief
    move.l 320(a6),320(a4)
    bra rendering1_4_next

rendering1_4_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_4_detail
    tst.b 6(a0)
    bne rendering1_4_top
    ori.w #16,d0

rendering1_4_top:
    tst.b 40(a0)
    bne rendering1_4_index
    ori.w #32,d0

rendering1_4_index:
    move.l 320(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),320(a4)
    bra rendering1_4_next

rendering1_4_relief:
    adda.w #8,a0
    adda.w #320,a4
    bsr relief_pose1
    bra rendering1_4_return

rendering1_4_detail:
    adda.w #8,a0
    adda.w #320,a4
    move.l 320(a2),a3
    jsr cell_complete

rendering1_4_return:
    adda.w #-324,a4
    adda.w #-8,a0

rendering1_4_next:
    move.w 10(a0),d0
    bne rendering1_5_solid
    move.w 8(a0),d3
    or.w 12(a0),d3
    andi.l #65535,d3
    or.l -24(a0),d3
    or.l 40(a0),d3
    bne rendering1_5_relief
    move.l 400(a6),400(a4)
    bra rendering1_5_next

rendering1_5_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_5_detail
    tst.b 8(a0)
    bne rendering1_5_top
    ori.w #16,d0

rendering1_5_top:
    tst.b 42(a0)
    bne rendering1_5_index
    ori.w #32,d0

rendering1_5_index:
    move.l 400(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),400(a4)
    bra rendering1_5_next

rendering1_5_relief:
    adda.w #10,a0
    adda.w #400,a4
    bsr relief_pose1
    bra rendering1_5_return

rendering1_5_detail:
    adda.w #10,a0
    adda.w #400,a4
    move.l 400(a2),a3
    jsr cell_complete

rendering1_5_return:
    adda.w #-404,a4
    adda.w #-10,a0

rendering1_5_next:
    move.w 12(a0),d0
    bne rendering1_6_solid
    move.w 10(a0),d3
    or.w 14(a0),d3
    andi.l #65535,d3
    or.l -22(a0),d3
    or.l 42(a0),d3
    bne rendering1_6_relief
    move.l 480(a6),480(a4)
    bra rendering1_6_next

rendering1_6_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_6_detail
    tst.b 10(a0)
    bne rendering1_6_top
    ori.w #16,d0

rendering1_6_top:
    tst.b 44(a0)
    bne rendering1_6_index
    ori.w #32,d0

rendering1_6_index:
    move.l 480(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),480(a4)
    bra rendering1_6_next

rendering1_6_relief:
    adda.w #12,a0
    adda.w #480,a4
    bsr relief_pose1
    bra rendering1_6_return

rendering1_6_detail:
    adda.w #12,a0
    adda.w #480,a4
    move.l 480(a2),a3
    jsr cell_complete

rendering1_6_return:
    adda.w #-484,a4
    adda.w #-12,a0

rendering1_6_next:
    move.w 14(a0),d0
    bne rendering1_7_solid
    move.w 12(a0),d3
    or.w 16(a0),d3
    andi.l #65535,d3
    or.l -20(a0),d3
    or.l 44(a0),d3
    bne rendering1_7_relief
    move.l 560(a6),560(a4)
    bra rendering1_7_next

rendering1_7_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_7_detail
    tst.b 12(a0)
    bne rendering1_7_top
    ori.w #16,d0

rendering1_7_top:
    tst.b 46(a0)
    bne rendering1_7_index
    ori.w #32,d0

rendering1_7_index:
    move.l 560(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),560(a4)
    bra rendering1_7_next

rendering1_7_relief:
    adda.w #14,a0
    adda.w #560,a4
    bsr relief_pose1
    bra rendering1_7_return

rendering1_7_detail:
    adda.w #14,a0
    adda.w #560,a4
    move.l 560(a2),a3
    jsr cell_complete

rendering1_7_return:
    adda.w #-564,a4
    adda.w #-14,a0

rendering1_7_next:
    move.w 16(a0),d0
    bne rendering1_8_solid
    move.w 14(a0),d3
    or.w 18(a0),d3
    andi.l #65535,d3
    or.l -18(a0),d3
    or.l 46(a0),d3
    bne rendering1_8_relief
    move.l 640(a6),640(a4)
    bra rendering1_8_next

rendering1_8_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_8_detail
    tst.b 14(a0)
    bne rendering1_8_top
    ori.w #16,d0

rendering1_8_top:
    tst.b 48(a0)
    bne rendering1_8_index
    ori.w #32,d0

rendering1_8_index:
    move.l 640(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),640(a4)
    bra rendering1_8_next

rendering1_8_relief:
    adda.w #16,a0
    adda.w #640,a4
    bsr relief_pose1
    bra rendering1_8_return

rendering1_8_detail:
    adda.w #16,a0
    adda.w #640,a4
    move.l 640(a2),a3
    jsr cell_complete

rendering1_8_return:
    adda.w #-644,a4
    adda.w #-16,a0

rendering1_8_next:
    move.w 18(a0),d0
    bne rendering1_9_solid
    move.w 16(a0),d3
    andi.l #65535,d3
    or.l -16(a0),d3
    or.l 48(a0),d3
    bne rendering1_9_relief
    move.l 720(a6),720(a4)
    bra rendering1_9_next

rendering1_9_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering1_9_detail
    tst.b 16(a0)
    bne rendering1_9_top
    ori.w #16,d0

rendering1_9_top:
    tst.b 50(a0)
    bne rendering1_9_index
    ori.w #32,d0

rendering1_9_index:
    move.l 720(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),720(a4)
    bra rendering1_9_next

rendering1_9_relief:
    adda.w #18,a0
    adda.w #720,a4
    bsr relief_pose1
    bra rendering1_9_return

rendering1_9_detail:
    adda.w #18,a0
    adda.w #720,a4
    move.l 720(a2),a3
    jsr cell_complete

rendering1_9_return:
    adda.w #-724,a4
    adda.w #-18,a0

rendering1_9_next:
rendering1_advance:
    adda.w #-32,a0
    moveq #40,d0
    btst #0,d6
    bne rendering1_odd
    moveq #-36,d0

rendering1_odd:
    adda.w d0,a6
    adda.w d0,a2
    adda.w d0,a4
    dbra d6,rendering1_loop
    adda.w #760,a4
    rts

rendering2_loop:
    btst d6,d1
    bne rendering2_full
    move.l 0(a6),0(a4)
    move.l 80(a6),80(a4)
    move.l 160(a6),160(a4)
    move.l 240(a6),240(a4)
    move.l 320(a6),320(a4)
    move.l 400(a6),400(a4)
    move.l 480(a6),480(a4)
    move.l 560(a6),560(a4)
    move.l 640(a6),640(a4)
    move.l 720(a6),720(a4)
    bra rendering2_advance

rendering2_full:
    move.w 0(a0),d0
    bne rendering2_0_solid
    move.w 2(a0),d3
    andi.l #65535,d3
    or.l -32(a0),d3
    or.l 32(a0),d3
    bne rendering2_0_relief
    move.l 0(a6),0(a4)
    bra rendering2_0_next

rendering2_0_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_0_detail
    tst.b 32(a0)
    bne rendering2_0_index
    ori.w #32,d0

rendering2_0_index:
    move.l 0(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),0(a4)
    bra rendering2_0_next

rendering2_0_relief:
    bsr relief_pose2
    bra rendering2_0_return

rendering2_0_detail:
    move.l 0(a2),a3
    jsr cell_complete

rendering2_0_return:
    adda.w #-4,a4

rendering2_0_next:
    move.w 2(a0),d0
    bne rendering2_1_solid
    move.w 0(a0),d3
    or.w 4(a0),d3
    andi.l #65535,d3
    or.l -30(a0),d3
    or.l 34(a0),d3
    bne rendering2_1_relief
    move.l 80(a6),80(a4)
    bra rendering2_1_next

rendering2_1_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_1_detail
    tst.b 0(a0)
    bne rendering2_1_top
    ori.w #16,d0

rendering2_1_top:
    tst.b 34(a0)
    bne rendering2_1_index
    ori.w #32,d0

rendering2_1_index:
    move.l 80(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),80(a4)
    bra rendering2_1_next

rendering2_1_relief:
    adda.w #2,a0
    adda.w #80,a4
    bsr relief_pose2
    bra rendering2_1_return

rendering2_1_detail:
    adda.w #2,a0
    adda.w #80,a4
    move.l 80(a2),a3
    jsr cell_complete

rendering2_1_return:
    adda.w #-84,a4
    adda.w #-2,a0

rendering2_1_next:
    move.w 4(a0),d0
    bne rendering2_2_solid
    move.w 2(a0),d3
    or.w 6(a0),d3
    andi.l #65535,d3
    or.l -28(a0),d3
    or.l 36(a0),d3
    bne rendering2_2_relief
    move.l 160(a6),160(a4)
    bra rendering2_2_next

rendering2_2_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_2_detail
    tst.b 2(a0)
    bne rendering2_2_top
    ori.w #16,d0

rendering2_2_top:
    tst.b 36(a0)
    bne rendering2_2_index
    ori.w #32,d0

rendering2_2_index:
    move.l 160(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),160(a4)
    bra rendering2_2_next

rendering2_2_relief:
    adda.w #4,a0
    adda.w #160,a4
    bsr relief_pose2
    bra rendering2_2_return

rendering2_2_detail:
    adda.w #4,a0
    adda.w #160,a4
    move.l 160(a2),a3
    jsr cell_complete

rendering2_2_return:
    adda.w #-164,a4
    adda.w #-4,a0

rendering2_2_next:
    move.w 6(a0),d0
    bne rendering2_3_solid
    move.w 4(a0),d3
    or.w 8(a0),d3
    andi.l #65535,d3
    or.l -26(a0),d3
    or.l 38(a0),d3
    bne rendering2_3_relief
    move.l 240(a6),240(a4)
    bra rendering2_3_next

rendering2_3_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_3_detail
    tst.b 4(a0)
    bne rendering2_3_top
    ori.w #16,d0

rendering2_3_top:
    tst.b 38(a0)
    bne rendering2_3_index
    ori.w #32,d0

rendering2_3_index:
    move.l 240(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),240(a4)
    bra rendering2_3_next

rendering2_3_relief:
    adda.w #6,a0
    adda.w #240,a4
    bsr relief_pose2
    bra rendering2_3_return

rendering2_3_detail:
    adda.w #6,a0
    adda.w #240,a4
    move.l 240(a2),a3
    jsr cell_complete

rendering2_3_return:
    adda.w #-244,a4
    adda.w #-6,a0

rendering2_3_next:
    move.w 8(a0),d0
    bne rendering2_4_solid
    move.w 6(a0),d3
    or.w 10(a0),d3
    andi.l #65535,d3
    or.l -24(a0),d3
    or.l 40(a0),d3
    bne rendering2_4_relief
    move.l 320(a6),320(a4)
    bra rendering2_4_next

rendering2_4_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_4_detail
    tst.b 6(a0)
    bne rendering2_4_top
    ori.w #16,d0

rendering2_4_top:
    tst.b 40(a0)
    bne rendering2_4_index
    ori.w #32,d0

rendering2_4_index:
    move.l 320(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),320(a4)
    bra rendering2_4_next

rendering2_4_relief:
    adda.w #8,a0
    adda.w #320,a4
    bsr relief_pose2
    bra rendering2_4_return

rendering2_4_detail:
    adda.w #8,a0
    adda.w #320,a4
    move.l 320(a2),a3
    jsr cell_complete

rendering2_4_return:
    adda.w #-324,a4
    adda.w #-8,a0

rendering2_4_next:
    move.w 10(a0),d0
    bne rendering2_5_solid
    move.w 8(a0),d3
    or.w 12(a0),d3
    andi.l #65535,d3
    or.l -22(a0),d3
    or.l 42(a0),d3
    bne rendering2_5_relief
    move.l 400(a6),400(a4)
    bra rendering2_5_next

rendering2_5_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_5_detail
    tst.b 8(a0)
    bne rendering2_5_top
    ori.w #16,d0

rendering2_5_top:
    tst.b 42(a0)
    bne rendering2_5_index
    ori.w #32,d0

rendering2_5_index:
    move.l 400(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),400(a4)
    bra rendering2_5_next

rendering2_5_relief:
    adda.w #10,a0
    adda.w #400,a4
    bsr relief_pose2
    bra rendering2_5_return

rendering2_5_detail:
    adda.w #10,a0
    adda.w #400,a4
    move.l 400(a2),a3
    jsr cell_complete

rendering2_5_return:
    adda.w #-404,a4
    adda.w #-10,a0

rendering2_5_next:
    move.w 12(a0),d0
    bne rendering2_6_solid
    move.w 10(a0),d3
    or.w 14(a0),d3
    andi.l #65535,d3
    or.l -20(a0),d3
    or.l 44(a0),d3
    bne rendering2_6_relief
    move.l 480(a6),480(a4)
    bra rendering2_6_next

rendering2_6_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_6_detail
    tst.b 10(a0)
    bne rendering2_6_top
    ori.w #16,d0

rendering2_6_top:
    tst.b 44(a0)
    bne rendering2_6_index
    ori.w #32,d0

rendering2_6_index:
    move.l 480(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),480(a4)
    bra rendering2_6_next

rendering2_6_relief:
    adda.w #12,a0
    adda.w #480,a4
    bsr relief_pose2
    bra rendering2_6_return

rendering2_6_detail:
    adda.w #12,a0
    adda.w #480,a4
    move.l 480(a2),a3
    jsr cell_complete

rendering2_6_return:
    adda.w #-484,a4
    adda.w #-12,a0

rendering2_6_next:
    move.w 14(a0),d0
    bne rendering2_7_solid
    move.w 12(a0),d3
    or.w 16(a0),d3
    andi.l #65535,d3
    or.l -18(a0),d3
    or.l 46(a0),d3
    bne rendering2_7_relief
    move.l 560(a6),560(a4)
    bra rendering2_7_next

rendering2_7_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_7_detail
    tst.b 12(a0)
    bne rendering2_7_top
    ori.w #16,d0

rendering2_7_top:
    tst.b 46(a0)
    bne rendering2_7_index
    ori.w #32,d0

rendering2_7_index:
    move.l 560(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),560(a4)
    bra rendering2_7_next

rendering2_7_relief:
    adda.w #14,a0
    adda.w #560,a4
    bsr relief_pose2
    bra rendering2_7_return

rendering2_7_detail:
    adda.w #14,a0
    adda.w #560,a4
    move.l 560(a2),a3
    jsr cell_complete

rendering2_7_return:
    adda.w #-564,a4
    adda.w #-14,a0

rendering2_7_next:
    move.w 16(a0),d0
    bne rendering2_8_solid
    move.w 14(a0),d3
    or.w 18(a0),d3
    andi.l #65535,d3
    or.l -16(a0),d3
    or.l 48(a0),d3
    bne rendering2_8_relief
    move.l 640(a6),640(a4)
    bra rendering2_8_next

rendering2_8_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_8_detail
    tst.b 14(a0)
    bne rendering2_8_top
    ori.w #16,d0

rendering2_8_top:
    tst.b 48(a0)
    bne rendering2_8_index
    ori.w #32,d0

rendering2_8_index:
    move.l 640(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),640(a4)
    bra rendering2_8_next

rendering2_8_relief:
    adda.w #16,a0
    adda.w #640,a4
    bsr relief_pose2
    bra rendering2_8_return

rendering2_8_detail:
    adda.w #16,a0
    adda.w #640,a4
    move.l 640(a2),a3
    jsr cell_complete

rendering2_8_return:
    adda.w #-644,a4
    adda.w #-16,a0

rendering2_8_next:
    move.w 18(a0),d0
    bne rendering2_9_solid
    move.w 16(a0),d3
    or.w -14(a0),d3
    or.w 50(a0),d3
    bne rendering2_9_relief
    move.l 720(a6),720(a4)
    bra rendering2_9_next

rendering2_9_solid:
    andi.w #4095,d0
    cmpi.w #8,d0
    bhi rendering2_9_detail
    tst.b 16(a0)
    bne rendering2_9_top
    ori.w #16,d0

rendering2_9_top:
    tst.b 50(a0)
    bne rendering2_9_index
    ori.w #32,d0

rendering2_9_index:
    move.l 720(a2),a3
    lsl.w #2,d0
    move.l (a3,d0.w),720(a4)
    bra rendering2_9_next

rendering2_9_relief:
    adda.w #18,a0
    adda.w #720,a4
    bsr relief_pose2
    bra rendering2_9_return

rendering2_9_detail:
    adda.w #18,a0
    adda.w #720,a4
    move.l 720(a2),a3
    jsr cell_complete

rendering2_9_return:
    adda.w #-724,a4
    adda.w #-18,a0

rendering2_9_next:
rendering2_advance:
    adda.w #-32,a0
    moveq #40,d0
    btst #0,d6
    bne rendering2_odd
    moveq #-36,d0

rendering2_odd:
    adda.w d0,a6
    adda.w d0,a2
    adda.w d0,a4
    dbra d6,rendering2_loop
    adda.w #760,a4
    rts

relief_pose1:
    cmpi.w #5,d6
    bcs relief_pose1_bottom
    tst.w 30(a0)
    beq relief_pose1_faces
    moveq #2,d0
    bra relief_pose1_faces

relief_pose1_bottom:
    move.w -34(a0),d3
    beq relief_pose1_faces
    cmpi.w #256,d3
    bcs relief_pose1_moving
    moveq #4,d0

relief_pose1_faces:
    move.w -32(a0),d3
    beq relief_pose1_8
    cmpi.w #256,d3
    bcs relief_pose1_moving
    addq.w #8,d0

relief_pose1_8:
    move.w 32(a0),d3
    beq relief_pose1_16
    cmpi.w #256,d3
    bcs relief_pose1_moving
    ori.w #16,d0

relief_pose1_16:
    move.w -2(a0),d3
    beq relief_pose1_32
    cmpi.w #256,d3
    bcs relief_pose1_moving
    ori.w #32,d0

relief_pose1_32:
    jmp nega_address

relief_pose1_moving:
    moveq #0,d0
    move.l a0,a3
    adda.w d5,a3
    jmp relief_used

relief_pose2:
    cmpi.w #5,d6
    bcs relief_pose2_bottom
    tst.w 34(a0)
    beq relief_pose2_faces
    moveq #2,d0
    bra relief_pose2_faces

relief_pose2_bottom:
    move.w -30(a0),d3
    beq relief_pose2_faces
    cmpi.w #256,d3
    bcs relief_pose2_moving
    moveq #4,d0

relief_pose2_faces:
    move.w -32(a0),d3
    beq relief_pose2_8
    cmpi.w #256,d3
    bcs relief_pose2_moving
    addq.w #8,d0

relief_pose2_8:
    move.w 32(a0),d3
    beq relief_pose2_16
    cmpi.w #256,d3
    bcs relief_pose2_moving
    ori.w #16,d0

relief_pose2_16:
    move.w -2(a0),d3
    beq relief_pose2_32
    cmpi.w #256,d3
    bcs relief_pose2_moving
    ori.w #32,d0

relief_pose2_32:
    move.w 2(a0),d3
    beq relief_pose2_64
    cmpi.w #256,d3
    bcs relief_pose2_moving
    ori.w #64,d0

relief_pose2_64:
    jmp nega_address

relief_pose2_moving:
    moveq #0,d0
    move.l a0,a3
    adda.w d5,a3
    jmp relief_used
