; Handle the reduced playfield at the end of a round.

; @timing fixed
    bra clear_columns
    bra pressure_flight
    bra adjust_verdict
    bra extend_empty
    bra patience_duel
    bra columns_visible
    bra pressure_silver
; @timing relax

clear_columns:
    moveq #0,d0
    moveq #19,d2

clear_empty:
    move.w d5,ADDR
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
    addi.w #64,d5
    dbra d2,clear_empty
    move.w #32,INC
    rts

pressure_flight:
    cmpi.w #203,SESSION
    bne pressure_resume
    lea $400000+29*32+4,a2
    cmpi.w #PROJ1,d5
    beq pressure_without_red
    lea $400000+149*32+4,a2

pressure_without_red:
    bsr pressure_silver

pressure_resume:
    jsr pick_projection
    move.w SESSION,d0
    subi.w #203,d0
    lea pressure_dy,a0
    moveq #0,d2
    move.b (a0,d0.w),d2
    lsl.w #7,d2
    moveq #57,d4
    lea pressure_width_g,a0
    cmpi.w #PROJ1,d5
    beq pressure_direction
    move.w #261,d4
    lea pressure_width_d,a0

pressure_direction:
    moveq #0,d3
    move.b (a0,d0.w),d3
    move.w 2(a2),d6
    addq.l #4,a2
    move.w d6,d1
    addq.w #1,d1
    add.w d1,d1
    lea (a2,d1.w),a3
    lea (a3,d1.w),a4
    moveq #0,d7
    addi.w #$8000,d5

pressure_column:
    move.w (a4)+,d0
    lsr.w #7,d0
    sub.w d4,d0
    muls d3,d0
    addq.w #8,d0
    lsr.w #4,d0
    add.w d4,d0
    lsl.w #7,d0
    move.w (a2)+,d1
    move.b d3,-(a7)
    subq.w #1,d3
    lsl.w #8,d3
    move.b d1,d3
    move.w d5,ADDR
    move.w d3,(a1)
    moveq #0,d3
    move.b (a7)+,d3
    addi.w #$400,d5
    move.w d5,ADDR
    move.w d0,(a1)
    subi.w #$200,d5
    move.w d5,ADDR
    move.w (a3)+,d0
    sub.w d2,d0
    cmpi.w #7,d7
    bcs pressure_y
    cmpi.w #10,d7
    bcc pressure_y
    moveq #0,d0

pressure_y:
    move.w d0,(a1)
    subi.w #$1ff,d5
    addq.w #1,d7
    dbra d6,pressure_column
    move.w #6,$2ffff0
    moveq #1,d0
    rts

pressure_dy:
    dc.b 0,1,2,4,6,9,12,16,20,25,30,36,43,50,58,66,75,84,94,105,117,129,142,156,171,187,203

pressure_width_g:
    dc.b 16,16,16,16,16,16,16,16,15,14,14,13,12,11,10,9,8,7,5,5,6,7,8,9,10,11,12

pressure_width_d:
    dc.b 16,15,15,14,13,13,12,11,10,9,8,7,6,5,6,7,8,9,10,11,12,13,14,15,15,16,16,0

adjust_verdict:
    cmpi.w #16,J1+VIEW
    beq keep_strip
    cmpi.w #16,J2+VIEW
    bne check_projection

keep_strip:
    move.w #1,MG_LIMIT

check_projection:
    tst.l $100150
    beq pressure_return
    move.w #2,MG_LIMIT
    tst.w $100150
    beq check_right
    tst.w J2+ACTIVE
    bne check_right
    lea $400000+29*32+4,a2
    bsr pressure_silver

check_right:
    tst.w $100152
    beq pressure_return
    tst.w J1+ACTIVE
    bne pressure_return
    lea $400000+149*32+4,a2

pressure_silver:
    lea pressure_gray,a0
    moveq #6,d0

pressure_words:
    move.l (a0)+,(a2)+
    dbra d0,pressure_words
    adda.w #14,a2
    moveq #8,d0

pressure_mixed:
    move.w (a0)+,(a2)+
    dbra d0,pressure_mixed

pressure_return:
    rts

pressure_gray:
    dc.w $222,$333,$444,$555,$666,$777,$888,$999,$aaa,$bbb,$ccc,$ddd,$eee,$fff
    dc.w $333,$444,$555,$777,$888,$aaa,$bbb,$ddd,$eee

volley_hold:
    tst.w MG_LIMIT
    beq pressure_return
    lea MG_FIRE,a0
    moveq #2,d0

volley_age:
    move.w (a0),d1
    cmpi.w #60,d1
    bhi volley_next
    cmp.w (a4),d1
    bhi volley_obscured

volley_next:
    addq.l #8,a0
    dbra d0,volley_age
    moveq #0,d0
    rts

volley_obscured:
    moveq #1,d0
    rts

volley_show:
    cmpi.w #2,MG_LIMIT
    beq volley_without_well
    jmp volley_well

volley_without_well:
    adda.w #256,a0
    adda.w #6,a2
    rts

extend_empty:
    jsr hide_grid
    cmpi.w #18,VIEW(a5)
    bne pressure_background
    move.w #1,INC
    move.w d5,d4
    lsl.w #6,d4
    addi.w #10*64+20,d4
    moveq #19,d2
    moveq #0,d0

pressure_foot:
    move.w d4,ADDR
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
    addi.w #64,d4
    dbra d2,pressure_foot

pressure_background:
    jmp switch_plan

patience_duel:
    move.w MG_TICK,d0
    andi.w #127,d0
    cmpi.w #96,d0
    bcc.s patience_end
    move.w #PROJ2+90,d1
    move.w #9*128,d2
    cmpi.w #1,MG_LOSER
    beq.s patience_side
    addi.w #204*128,d2

patience_side:
    move.w #(503-104)*128+2,d3
    moveq #1,d4
    moveq #5,d5
    move.w #END_PATIENCE,d6
    moveq #0,d7
    jmp banner

patience_end:
    rts

columns_visible:
    moveq #24,d2
    tst.b FINISH
    beq.s columns_end
    cmpi.w #202,SESSION
    bne.s columns_end
    moveq #19,d2

columns_end:
    rts

end_pressure:
