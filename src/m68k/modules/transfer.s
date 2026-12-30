; Move the second set of sprites during a round transition.

cmpi.w #203,SESSION
    bcc rotation_output
    cmpi.w #201,SESSION
    bne rotation_test
    cmpi.w #1,MG_LOSER
    bne rotation_test
    lea MG_LUT,a1
    move.w #3,$2ffff0
    lea MG_LEFT_A,a0
    move.w #18*9-1,d0
    bsr rotation_copy
    move.w #4,$2ffff0
    lea MG_LEFT_B,a0
    moveq #9*9-1,d0
    bsr rotation_copy
    move.w #0,$2ffff0

rotation_test:
    tst.w MG_FIRE
    bne rotation_fireworks
    tst.w MG_FIRE+8
    bne rotation_fireworks
    tst.w MG_FIRE+16
    beq rotation_end

rotation_fireworks:
    move.w #6,$2ffff0

rotation_animate:
    jsr MG_FRAME+16

rotation_restore:
    move.w #0,$2ffff0

rotation_end:
    rts

rotation_copy:
    move.l (a0)+,(a1)+
    dbra d0,rotation_copy
    rts

rotation_output:
    move.w #6,$2ffff0
    move.w #1,INC
    lea DATA,a1
    jsr MG_TRANSITION
    cmpi.w #221,SESSION
    bls rotation_animate
    move.w #32,INC
    bra rotation_restore
