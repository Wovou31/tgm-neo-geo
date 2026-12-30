; Update visible particle faces in the second effects bank.

move.w (a1)+,d7
    subq.w #1,d7
    addq.w #2,a1
    lea $106da0,a4
    moveq #0,d6
    move.w d4,-(a7)

reflection_cube:
    moveq #0,d0
    move.w (a1)+,d0
    cmpi.w #15*RANK_LEAD,d0
    bcs cube_outside_glass
    move.w d3,d2
    mulu #STRIDE_LEAD,d2
    add.l d2,d0
    lea BROKEN_LEAD,a0
    move.l a0,d2
    add.l d0,d2
    move.l d2,a0
    moveq #0,d5
    move.w (a1)+,d5
    lea (a0,d5.w),a5
    move.w 4(a5),d1
    lsr.w #7,d1
    subi.w #473,d1
    neg.w d1
    andi.w #511,d1
    cmpi.w #42,d1
    bcc cube_ignore
    mulu #164,d1
    move.w 2(a5),d2
    lsr.w #7,d2
    sub.w (a7),d2
    cmpi.w #72,d2
    bhi cube_ignore
    add.w d2,d1
    add.w d2,d1
    move.w 2(a5),d2
    andi.w #127,d2
    lsl.w #2,d2
    add.w d7,d2
    move.w d2,(a4)+
    move.w d1,(a4)+
    moveq #0,d2
    move.w (a0),d2
    move.w 2(a1),d0
    mulu d3,d0
    add.l d2,d0
    swap d0
    add.w d0,d0
    moveq #0,d1
    move.w -4(a1),d1
    divu #RANK_LEAD,d1
    neg.w d1
    addi.w #19,d1
    mulu #18,d1
    add.w d3,d1
    mulu #20,d1
    subq.w #2,d5
    divu #3,d5
    add.w d5,d1
    lea POSITIONS_REFLECTIONS,a0
    add.w (a0,d1.w),d0
    lea ANGLES_REFLECTIONS,a0
    move.w (a0,d0.w),(a4)+
    addq.w #1,d6
    bra cube_ignore

cube_outside_glass:
    addq.w #2,a1

cube_ignore:
    addq.w #4,a1
    dbra d7,reflection_cube
    addq.w #2,a7
    tst.w d6
    beq reflections_end
    move.w d6,$106d80
    lea $106d82,a3
    lea $106da0,a2
    move.w -4(a1),d5
    lsr.w #8,d5
    subi.w #TINT_CUBES+1,d5
    mulu #12,d5
    addi.w #126,d5
    subq.w #1,d6

reflections_order:
    move.w $106d80,d1
    subq.w #1,d1
    moveq #-1,d0
    move.l a2,a1

lookup_face:
    cmp.w (a1),d0
    bls other_face
    move.w (a1),d0
    move.l a1,a4

other_face:
    addq.w #6,a1
    dbra d1,lookup_face
    move.w #-1,(a4)+
    move.w (a4)+,d0
    lea $107000,a1
    adda.w d0,a1
    andi.l #65535,d0
    divu #164,d0
    cmpi.w #27,d0
    bls remember_line
    move.w #27,d0

remember_line:
    move.w d0,d1
    mulu #164,d1
    swap d0
    add.w d1,d0

remember_face:
    move.w d0,(a3)+
    lea MASKS_REFLECTIONS,a0
    adda.w (a4),a0
    lea INDEX_REFLECTIONS,a4
    moveq #0,d4
    move.b (a0)+,d4
    subq.w #1,d4

line_face:
    move.l a1,d1
    cmpi.l #$107000+164*42,d1
    bcc reflections_continue
    moveq #0,d1
    move.b (a0)+,d1
    add.w d1,d1
    lea LINES_REFLECTIONS,a5
    adda.w (a4,d1.w),a5
    move.l a1,-(a7)
    moveq #0,d1
    move.b (a5)+,d1
    adda.w d1,a1
    move.b (a5)+,d1
    beq line_empty
    subq.w #1,d1

paint_face:
    moveq #0,d2
    move.b (a5)+,d2
    add.w d5,d2
    move.w d2,(a1)+
    dbra d1,paint_face

line_empty:
    move.l (a7)+,a1
    adda.w #164,a1
    dbra d4,line_face

reflections_continue:
    dbra d6,reflections_order

reflections_end:
    rts
