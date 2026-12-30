; Light the grade badge on promotion and animate its halo.

; Age zero is idle. Stop the glow when the age reaches 53.
grade_light_grade:
    move.w AGE_GRADE,d0
    beq grade_rest
    addq.w #1,AGE_GRADE
    cmpi.w #53,d0
    bcs grade_glow_in_progress
    clr.w AGE_GRADE
    moveq #0,d6
    bra grade_tints

grade_rest:
    moveq #0,d6
    bra grade_choice_section

grade_glow_in_progress:
    lea DATES_GRADE,a0
    move.b (a0,d0.w),d0
    jsr op_grade_glow
    move.w d0,d6
    beq grade_tints
    subq.w #1,d0
    mulu #96,d0
    lea TONES_GRADE,a0
    adda.w d0,a0
    lea $400000+158*32,a2
    moveq #2,d0
    bsr grade_copy_light

grade_tints:
    move.w #-1,POSE_REFLECTION

grade_choice_section:
    cmpi.w #18,56(a5)
    bne grade_section
    move.w d6,d0
    lsl.w #5,d0
    lea END_TONES,a0
    adda.w d0,a0
    lea $400000+158*32,a2
    moveq #0,d0
    bsr grade_copy_light

grade_section:
    jsr op_grade_section
    add.w d1,d1
    move.w #72*128,d2
    cmpi.b #2,REGISTERED
    bne grade_pose
    move.w #199*128,d2
    addq.w #1,d1

grade_pose:
    cmp.w POSE_REFLECTION,d1
    beq grade_normal
    move.w d1,POSE_REFLECTION
    move.w d1,d3
    mulu #768,d1
    lea REFLECTIONS_INDICES,a0
    adda.w d1,a0
    lea REFLECTIONS_BACKGROUND,a3
    move.w d6,d4
    beq grade_curve
    subq.w #1,d4
    mulu REFLECTIONS_STRIDE,d4
    addi.l #REFLECTIONS_INKS,d4
    move.l d4,a3

grade_curve:
    lea $400000+190*32,a2
    move.w #47,d4
    bsr grade_ink
    move.w d3,d1
    mulu #192,d1
    lea REFLECTIONS_CONTINUE,a0
    adda.w d1,a0
    lea $400000+215*32,a2
    moveq #3,d4
    bsr grade_ink
    lea $400000+222*32,a2
    moveq #3,d4
    bsr grade_ink
    lea $400000+226*32,a2
    moveq #3,d4
    bsr grade_ink
    move.w d3,d1
    lsl.w #7,d1
    lea REFLECTIONS_END,a0
    adda.w d1,a0
    lea $400000+230*32,a2
    moveq #3,d4
    bsr grade_ink
    lea $400000+233*32,a2
    moveq #3,d4
    bsr grade_ink
    tst.b TWENTY
    beq grade_tiles
    btst #0,d3
    bne grade_tiles
    lea REFLECTIONS_OR,a0
    move.w d6,d1
    mulu #6,d1
    adda.w d1,a0
    lea $400000+195*32+2,a2
    move.l (a0)+,(a2)+
    move.w (a0)+,(a2)+
    bra grade_tiles

grade_ink:
    move.w (a0)+,d0
    move.w (a3,d0.w),(a2)+
    move.w (a0)+,d0
    move.w (a3,d0.w),(a2)+
    move.w (a0)+,d0
    move.w (a3,d0.w),(a2)+
    move.w (a0)+,d0
    move.w (a3,d0.w),(a2)+
    move.w (a0)+,d0
    move.w (a3,d0.w),(a2)+
    move.w (a0)+,d0
    move.w (a3,d0.w),(a2)+
    move.w (a0)+,d0
    move.w (a3,d0.w),(a2)+
    move.w (a0)+,d0
    move.w (a3,d0.w),(a2)+
    dbra d4,grade_ink
    rts

grade_tiles:
    cmp.w TILES_REFLECTION,d3
    beq grade_mode
    move.w d3,TILES_REFLECTION
    move.w d3,d1
    mulu #60,d1
    lea REFLECTIONS_XY,a0
    adda.w d1,a0
    move.w d3,d5
    mulu #10,d5
    addi.w #REFLECTIONS_TILES,d5
    move.w #PROJ2+40,d1
    moveq #9,d4

grade_layer:
    move.w d1,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w d1,d0
    lsl.w #6,d0
    move.w d0,ADDR
    move.w d5,(a1)
    move.w (a0)+,(a1)
    addq.w #1,d1
    addq.w #1,d5
    dbra d4,grade_layer
    mulu #27,d3
    addi.w #AURAS,d3
    move.w d3,d5
    move.w #BLOCKS2+32,d1
    move.w #190*256+5*16,d7
    moveq #2,d3

grade_halo_plan:
    moveq #2,d4

grade_halo_column:
    move.w d1,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    move.w d2,(a1)
    subi.w #$200,d0
    move.w d0,ADDR
    move.w #(503-21)*128+3,(a1)
    move.w d1,d0
    lsl.w #6,d0
    move.w d0,ADDR
    move.w d5,(a1)
    move.w d7,(a1)
    addq.w #1,d5
    addi.w #256,d7
    move.w d5,(a1)
    move.w d7,(a1)
    addq.w #1,d5
    cmpi.w #1,d4
    beq grade_bottom
    addi.w #256,d7

grade_bottom:
    move.w d5,(a1)
    move.w d7,(a1)
    addq.w #1,d5
    addi.w #256,d7
    addi.w #2048,d2
    addq.w #1,d1
    dbra d4,grade_halo_column
    subi.w #6144,d2
    dbra d3,grade_halo_plan

grade_mode:
    tst.w d6
    beq grade_normal
    move.w #158*256,d7
    rts

grade_normal:
    move.w #10*256,d7
    rts

grade_copy_light:
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    dbra d0,grade_copy_light
    rts
