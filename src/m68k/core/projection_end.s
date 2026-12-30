; Resolve the final perspective and release a player from the transition.

MG_LIMIT = $1000d8

verdict_send:
    clr.w MG_LIMIT
    jsr MG_SEND
    lea J1,a5
    bsr.s verdict_halt
    lea J2,a5

verdict_halt:
    cmpi.w #110,PH(a5)
    bcs.s verdict_end
    move.w ACTIVE(a5),d0
    beq.s verdict_end
    clr.w ACTIVE(a5)
    move.l FOE(a5),a4
    cmp.w VIEW(a4),d0
    bne.s verdict_matrix
    cmpi.w #3,d0
    beq.s verdict_retreat
    cmpi.w #16,d0
    beq.s verdict_retreat
    cmpi.w #18,d0
    bne.s verdict_matrix

verdict_retreat:
    tst.w FLASH(a4)
    beq.s verdict_matrix
    subq.w #1,FLASH(a4)

verdict_matrix:
    cmpi.w #3,VIEW(a5)
    bne.s verdict_end
    tst.w MG_TIE
    bne.s verdict_rest
    cmpi.w #2,MG_LOSER
    bne.s verdict_end

verdict_rest:
    clr.l VIEW(a5)

verdict_end:
    rts

verdict_moving:
    cmpi.w #1,SESSION
    bne.s verdict_pivot
    jsr MG_REDUCED+8

verdict_pivot:
    cmpi.w #202,SESSION
    bne verdict_shards
    move.w #1,INC
    lea DATA,a1
    moveq #0,d1
    move.w #$8200+BLOCKS1+20,ADDR
    moveq #2,d0
    bsr verdict_edge
    move.w #$8200+BLOCKS2+20,ADDR
    moveq #2,d0
    bsr verdict_edge
    lea $101000,a5
    move.w #$7046,d7
    cmpi.w #1,MG_LOSER
    beq.s verdict_face
    lea $101400,a5
    move.w #$7386,d7

verdict_face:
    cmpi.w #3,VIEW(a5)
    bne.s verdict_wait
    clr.l VIEW-$e00(a5)
    cmpi.w #1,MG_LOSER
    bne.s verdict_close
    tst.w $100150
    beq.s verdict_close
    jsr spin_keep
    bra.s verdict_wait

verdict_close:
    clr.l VIEW(a5)
    lea DATA,a1
    jsr projection
    jsr well

verdict_wait:
    cmpi.w #2,MG_LIMIT
    bne.s verdict_disc
    move.w #1,MG_LIMIT

verdict_disc:
    move.w #1,INC
    lea DATA,a1
    move.w #$8200+PROJ1+40,ADDR
    bsr.s verdict_posts
    move.w #$8200+PROJ2+40,ADDR
    bsr.s verdict_posts
    lea $101000,a5
    move.w #$7046,d7
    cmpi.w #1,MG_CONTINUE
    beq.s verdict_restore
    lea $101400,a5
    move.w #$7386,d7

verdict_restore:
    clr.l VIEW(a5)
    lea DATA,a1
    jsr projection

verdict_shards:
    jmp MG_VOLLEYS

verdict_posts:
    moveq #11,d0
    moveq #0,d1

verdict_edge:
    move.w d1,(a1)
    dbra d0,verdict_edge
    rts

verdict_reset:
    clr.w NUM(a0)
    clr.l LV(a0)
    clr.l PTS(a0)
    clr.l GAUGE(a0)
    clr.w ACTIVE(a0)
    clr.l MARK(a0)
    clr.l VIEW(a0)
    lea ROW(a0),a1
    lea WALLS,a0
    move.w #175,d0

verdict_empty:
    move.l (a0)+,(a1)+
    dbra d0,verdict_empty
    rts

verdict_stack:
    tst.w SESSION
    beq verdict_initial
    cmpi.w #110,PH(a5)
    beq verdict_initial
    bcs verdict_end
    cmpi.w #199,SESSION
    bne.s verdict_lines
    cmpi.w #3,VIEW(a5)
    bne verdict_end
    clr.w VIEW(a5)
    jsr compose_screen
    move.w #3,VIEW(a5)
    rts

verdict_lines:
    cmpi.w #1,SESSION
    beq.s verdict_ranks
    cmpi.w #112,PH(a5)
    bne verdict_end
    cmpi.w #4,CHECK(a5)
    bne verdict_end

verdict_ranks:
    lea ROW+642(a5),a0
    lea $2000(a5),a4
    moveq #14,d5
    cmpi.w #$7046,d7
    beq.s verdict_left
    move.w #139,d5

verdict_left:
    moveq #9,d6

verdict_column:
    moveq #1,d2

verdict_parity:
    moveq #9,d4

verdict_cell:
    moveq #0,d0
    move.b 1(a0),d0
    beq.s verdict_write
    andi.w #15,d0
    cmpi.w #1,d0
    beq.s verdict_ash
    add.w d5,d0
    lsl.w #8,d0
    bra.s verdict_write

verdict_ash:
    move.w #14*256,d0

verdict_write:
    move.l d0,(a4)+
    adda.w #-64,a0
    dbra d4,verdict_cell
    adda.w #608,a0
    dbra d2,verdict_parity
    adda.w #66,a0
    dbra d6,verdict_column
    jmp to_projection

verdict_initial:
    jmp moving_normal

verdict_gray:
    move.w d5,d0
    addi.w #$8200+7,d0
    move.w d0,ADDR
    moveq #0,d0
    move.w d0,(a1)
    move.w d0,(a1)
    move.w d0,(a1)
    rts

verdict_output:
    lea J1,a5
    lea $100150,a3
    move.w #PROJ1,d5
    cmpi.w #1,MG_LOSER
    beq.s verdict_side
    lea J2,a5
    addq.w #2,a3
    move.w #PROJ2,d5

verdict_side:
    moveq #0,d0
    tst.w (a3)
    beq.s verdict_return
    cmpi.w #230,SESSION
    beq.s verdict_remove
    cmpi.w #PROJ1,d5
    bne.s verdict_press
    cmpi.w #3,VIEW+$e00(a5)
    bne.s verdict_press
    jmp spin_descend

verdict_press:
    jmp MG_REDUCED+4

verdict_remove:
    clr.w (a3)
    clr.l VIEW(a5)
    clr.l VIEW+$e00(a5)
    jsr finish_projection
    move.w #1,INC

verdict_flight:
    moveq #1,d0

verdict_return:
    rts

verdict_filter:
    cmpi.w #16,VIEW(a5)
    bne.s verdict_return
    jsr radius_x
    cmpi.w #110,PH(a5)
    bcs.s verdict_return
    move.w COUNT(a5),d1
    beq.s verdict_return
    subq.w #1,d1
    lea ROW+34(a5),a0
    lea ROW+34-$e00(a5),a2

verdict_line:
    move.l (a2)+,(a0)+
    move.l (a2)+,(a0)+
    move.l (a2)+,(a0)+
    move.l (a2)+,(a0)+
    move.l (a2)+,(a0)+
    adda.w #12,a0
    adda.w #12,a2
    dbra d1,verdict_line
    rts

verdict_backdrop:
    lea PAL2,a0
    lea $400200,a2
    tst.w d7
    bne.s verdict_right
    tst.w $100150
    beq.s verdict_read
    moveq #6,d7

verdict_right:
    tst.w $100152
    beq.s verdict_read
    cmpi.w #19,d7
    rts

verdict_read:
    moveq #1,d0
    rts

verdict_bevel:
    btst #0,FINISH
    beq verdict_return
    cmpi.w #3,d2
    beq.s verdict_red
    cmpi.w #16,d2
    beq.s verdict_red
    cmpi.w #16,VIEW(a5)
    bne.s verdict_pause
    jsr pause_frame
    jsr tones_without_line

verdict_pause:
    moveq #1,d0
    rts

verdict_red:
    moveq #1,d1
    moveq #0,d0
    rts

end_verdict:
