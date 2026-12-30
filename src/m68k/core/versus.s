; Player handoff, attack queues and garbage transfer.

; Preserve twenty rows of 32 bytes before processing line changes.
capture:
    lea ROW+32(a5),a0
    lea BEFORE,a1
    move.w #159,d0

photo_l:
    move.l (a0)+,(a1)+
    dbra d0,photo_l
    rts

inspect_line:
    lea 2(a0),a1
    moveq #0,d0
    moveq #9,d1

vs_cell:
    move.w (a1),d2
    btst #10,d2
    beq vs_solid
    lsr.w #4,d2
    andi.w #31,d2
    tst.w USED(a5)
    bne record_item
    tst.w COUNT(a5)
    beq record_item
    bsr gray_previous

record_item:
    move.w d2,USED(a5)
    bra vs_advance

vs_solid:
    btst #9,d2
    beq vs_advance
    andi.w #$f0,d2
    cmpi.w #$20,d2
    bne vs_advance
    moveq #1,d0

vs_advance:
    addq.w #2,a1
    dbra d1,vs_cell
    tst.w d0
    beq vs_stash
    lea 2(a0),a1
    moveq #9,d1

vs_break:
    move.w (a1),d2
    andi.w #$2f0,d2
    cmpi.w #$220,d2
    bne vs_gone
    andi.w #$f00f,(a1)
    bra vs_bnext

vs_gone:
    clr.w (a1)

vs_bnext:
    addq.w #2,a1
    dbra d1,vs_break
    rts

vs_stash:
    move.l FOE(a5),a2
    move.w PENDING(a2),d1
    add.w STAGED(a5),d1
    cmpi.w #8,d1
    bcc do_return
    mulu #20,d1
    lea GARBAGE(a2),a1
    adda.w d1,a1
    moveq #19,d1
    sub.w d7,d1
    lsl.w #5,d1
    lea BEFORE+2,a2
    adda.w d1,a2
    moveq #9,d1

vs_copy:
    move.w (a2)+,d2
    cmpi.w #15,USED(a5)
    beq vs_keep
    andi.w #$f00f,d2

vs_keep:
    move.w d2,(a1)+
    dbra d1,vs_copy
    addq.w #1,STAGED(a5)
    rts

dispatch:
    moveq #19,d0
    lea ROW+32(a5),a0

vs_empty:
    lea 2(a0),a1
    moveq #9,d1

vs_empty_x:
    tst.w (a1)+
    bne vs_normal
    dbra d1,vs_empty_x
    adda.w #32,a0
    dbra d0,vs_empty
    move.w #1,FULL(a5)

vs_normal:
    tst.w OP_DOUBLE
    bne do_return
    cmpi.b #2,PLAYERS
    bne do_return
    tst.w USED(a5)
    bne decode
    jsr op_threshold
    bcs do_return
    move.l FOE(a5),a2
    tst.w FULL(a5)
    beq vs_send
    lea GARBAGE(a2),a0
    move.w PENDING(a2),d0
    mulu #20,d0
    adda.w d0,a0
    move.l a0,a1
    move.w STAGED(a5),d0
    mulu #20,d0
    adda.w d0,a1
    move.w STAGED(a5),d2

vs_bonus:
    move.w PENDING(a2),d0
    add.w STAGED(a5),d0
    cmpi.w #8,d0
    bcc vs_send
    moveq #4,d1

vs_repeat:
    move.l (a0)+,(a1)+
    dbra d1,vs_repeat
    addq.w #1,STAGED(a5)
    subq.w #1,d2
    bne vs_bonus

vs_send:
    move.w PENDING(a2),d0
    add.w STAGED(a5),d0
    move.w d0,PENDING(a2)
    rts

do_raise:
    lea ROW+20*32(a5),a0
    moveq #18,d0

vs_up:
    lea -30(a0),a1
    lea 2(a0),a2
    moveq #4,d1

vs_move:
    move.l (a1)+,(a2)+
    dbra d1,vs_move
    adda.w #-32,a0
    dbra d0,vs_up
    lea GARBAGE(a5),a1
    lea ROW+34(a5),a2
    moveq #4,d1

vs_floor:
    move.l (a1)+,(a2)+
    dbra d1,vs_floor
    lea GARBAGE(a5),a2
    moveq #34,d1

vs_fifo:
    move.l (a1)+,(a2)+
    dbra d1,vs_fifo
    subq.w #1,PENDING(a5)
    move.w #80,PH(a5)
    move.w #4,WAIT(a5)
    moveq #20,d0
    bra sound

delay_line:
    subq.w #1,WAIT(a5)
    bne do_return
    move.w #70,PH(a5)
    tst.w PENDING(a5)
    bne do_return
    move.w #81,PH(a5)
    move.w #15,WAIT(a5)
    rts

delay_final:
    subq.w #1,WAIT(a5)
    bne do_return
    move.w #100,PH(a5)
    rts

animate_gauge:
    move.w CHARGE(a5),d1
    beq green_gauge
    move.w GFLASH(a5),d0
    addq.w #1,GFLASH(a5)
    cmpi.w #1,d1
    bne flash_gauge
    andi.w #15,d0
    addi.w #520,d0
    bra frame_gauge

flash_gauge:
    andi.w #1,d0
    addi.w #536,d0
    bra frame_gauge

green_gauge:
    lea GGREEN_A(a5),a0
    btst #0,ELAPSED+3
    beq tint_gauge
    addq.w #2,a0

tint_gauge:
    move.w (a0),d0
    bne peak_gauge
    move.w #1,GDIR(a5)

peak_gauge:
    cmpi.w #25,d0
    bne advance_gauge
    move.w #-1,GDIR(a5)

advance_gauge:
    add.w GDIR(a5),d0
    move.w d0,(a0)
    move.w GAUGE(a5),d1
    mulu #26,d1
    add.w d1,d0

frame_gauge:
    move.w d0,GDISPLAY(a5)
    rts

load_gauge:
    move.w NEXTMARK(a5),MARK(a5)
    clr.w NEXTMARK(a5)
    move.w RESERVED(a5),SPECIAL(a5)
    clr.w RESERVED(a5)
    tst.w CFG_ITEMS
    beq vs_regular
    jsr op_charge
    bne do_return

vs_regular:
    cmpi.w #19,GAUGE(a5)
    bcc charge_max
    tst.w ACTIVE(a5)
    bne do_return
    addq.w #1,GAUGE(a5)
    cmpi.w #2,GAUGE(a5)
    bcc extinguish
    cmpi.w #1,CHARGE(a5)
    bne do_return
    move.w #2,CHARGE(a5)
    clr.w GFLASH(a5)
    rts

extinguish:
    clr.w CHARGE(a5)
    rts

charge_max:
    clr.w GAUGE(a5)
    move.w #1,CHARGE(a5)
    clr.w GFLASH(a5)
    cmpi.b #2,CFG_ITEMS
    bne vs_standard
    jsr op_draw
    tst.w d1
    beq do_return
    bra vs_custom

vs_standard:
    move.l ELAPSED,d4
    cmpi.l #16200,d4
    bcs step_item
    move.l #16200,d4

step_item:
    divu #1800,d4
    mulu #180,d4
    lea WEIGHT,a3
    adda.w d4,a3

vs_rand:
    move.l RNGFX,d0
    bsr generate
    move.l d0,RNGFX
    swap d0
    andi.l #32767,d0
    divu #180,d0
    swap d0
    move.l a3,a0
    adda.w d0,a0
    moveq #0,d1
    move.b (a0),d1
    move.w d1,d0
    lsl.w #2,d0
    lea BITS,a1
    adda.w d0,a1
    move.l (a1),d0
    and.l BAG(a5),d0
    beq vs_rand
    addq.w #1,d1

vs_custom:
    eor.l d0,BAG(a5)
    move.w d1,NEXTMARK(a5)
    move.w d1,BANNER(a5)
    addq.w #1,BAGCOUNT(a5)
    cmpi.w #10,BAGCOUNT(a5)
    bcs do_return
    clr.w BAGCOUNT(a5)
    move.l #$fffff,BAG(a5)
    rts

decode:
    clr.w BANNER(a5)
    clr.w NEXTMARK(a5)
    lea ROW+32(a5),a0
    moveq #19,d1

vs_unrow:
    lea 2(a0),a1
    moveq #9,d2

vs_unmark:
    move.w (a1),d0
    btst #10,d0
    beq vs_unext
    andi.w #$f00f,(a1)

vs_unext:
    addq.w #2,a1
    dbra d2,vs_unmark
    adda.w #32,a0
    dbra d1,vs_unrow
    rts

lock_local:
    bra paint

schedule:
    cmpi.w #8,WAITING(a5)
    bcc do_return
    move.w WAITING(a5),d0
    add.w d0,d0
    lea QUEUE(a5),a0
    adda.w d0,a0
    move.w USED(a5),(a0)
    addq.w #1,WAITING(a5)
    rts

shown_versus:
    bra gauges
