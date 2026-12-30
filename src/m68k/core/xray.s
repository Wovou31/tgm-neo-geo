; Hide settled cells while keeping the active piece visible.

radius_x:
    moveq #0,d0
    move.w FLASH(a5),d0
    beq do_return
    cmpi.w #301,d0
    bcc do_return
    subq.w #1,d0
    divu #60,d0
    swap d0
    lsr.w #1,d0
    lea ROW+34(a5),a0
    moveq #1,d2

mask_x:
    move.w d2,d1
    lsr.w #1,d1
    cmp.w d0,d1
    beq visible_x
    moveq #0,d3
    move.b d3,1(a0)
    move.b d3,33(a0)
    move.b d3,65(a0)
    move.b d3,97(a0)
    move.b d3,129(a0)
    move.b d3,161(a0)
    move.b d3,193(a0)
    move.b d3,225(a0)
    move.b d3,257(a0)
    move.b d3,289(a0)
    move.b d3,321(a0)
    move.b d3,353(a0)
    move.b d3,385(a0)
    move.b d3,417(a0)
    move.b d3,449(a0)
    move.b d3,481(a0)
    move.b d3,513(a0)
    move.b d3,545(a0)
    move.b d3,577(a0)
    move.b d3,609(a0)

visible_x:
    addq.w #2,a0
    addq.w #1,d2
    cmpi.w #11,d2
    bcs mask_x
    rts

compose_xray:
    move.w #3,$2ffff0
    lea HOLLOW_XRAY1,a1
    moveq #-2,d5
    cmpi.w #$7046,d7
    beq xray_begin
    lea HOLLOW_XRAY2,a1
    moveq #2,d5

xray_begin:
    move.l a5,-(a7)
    move.l a6,-(a7)
    jsr RANKS_XRAY
    move.l (a7)+,a6
    move.l (a7)+,a5
    move.w #0,$2ffff0
    rts

xray_pattern:
    cmpi.w #256,d0
    bcc xray_special
    tst.w d2
    beq xray_tile
    move.w d2,d3
    ori.w #$800,d3
    btst #7,d0
    beq xray_mark
    ori.w #32,d3

xray_mark:
    move.w d3,d0
    bra xray_tile

xray_special:
    btst #10,d0
    bne xray_tile
    move.w d0,d3
    andi.w #$f0,d3
    cmpi.w #$10,d3
    bne xray_hard
    moveq #1,d0
    bra xray_tile

xray_hard:
    cmpi.w #$20,d3
    bne xray_simple
    moveq #9,d0
    bra xray_tile

xray_simple:
    andi.w #15,d0

xray_tile:
    move.l a3,-(a7)
    move.l a5,a3
    jsr VIEW_ICON
    move.l (a7)+,a3
    rts

tones_xray:
    bsr tones_without_line
    bra remove_shot

tones_without_line:
    move.w #3,$2ffff0
    tst.w d7
    bne tones_xray_right
    lea TONES_XRAY1,a0
    bsr tones_hollow_left
    bra tones_nega_end

tones_xray_right:
    lea TONES_XRAY2,a0
    bsr tones_hollow_right
    bra tones_nega_end
