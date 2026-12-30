; Alternate recoil positions and update the impacted cells.

recoil:
    move.w FLASH(a5),d0
    subi.w #82,d0
    cmpi.w #19,d0
    bhi do_return
    addq.w #1,d0
    lsr.w #1,d0
    andi.w #1,d0
    addi.w #20,d0
    move.w d0,VIEW(a5)
    rts

index_recoil:
    move.w VIEW(a5),d0
    subi.w #20,d0
    cmpi.w #$7386,d7
    bne do_return
    addq.w #2,d0
    rts

place_recoil:
    bsr index_recoil
    lea COORD_LEAD,a0
    lea PREVIEW_LEAD,a4
    move.w d0,d2
    mulu #100,d2
    adda.w d2,a0
    mulu #168,d0
    adda.w d0,a4
    bra positions_fixed

compose_recoil:
    bsr index_recoil
    mulu #800,d0
    lea GRID_LEAD,a2
    adda.w d0,a2
    lea ROW+642(a5),a0
    lea $2000(a5),a4
    moveq #9,d6

column_recoil:
    moveq #1,d2

parity_recoil:
    moveq #9,d4

row_recoil:
    move.l (a2)+,a3
    move.w (a0),d0
    beq empty_recoil
    move.w d0,d3
    andi.w #15,d0
    andi.w #$f0,d3
    cmpi.w #$10,d3
    bne hard_recoil
    moveq #1,d0

hard_recoil:
    cmpi.w #$20,d3
    bne full_recoil
    moveq #9,d0

full_recoil:
    tst.b -2(a0)
    bne top_recoil
    ori.w #16,d0

top_recoil:
    tst.b 32(a0)
    bne index_cell
    ori.w #32,d0
    bra index_cell

empty_recoil:
    tst.b -2(a0)
    beq above_recoil
    cmpi.b #$ff,-2(a0)
    beq above_recoil
    ori.w #16,d0

above_recoil:
    tst.b 32(a0)
    beq index_cell
    ori.w #32,d0

index_cell:
    lsl.w #2,d0
    adda.w d0,a3
    move.l (a3),(a4)+
    adda.w #-64,a0
    dbra d4,row_recoil
    adda.w #608,a0
    dbra d2,parity_recoil
    adda.w #66,a0
    dbra d6,column_recoil
    bra reflection_opponent

lead_moving:
    move.w VIEW(a5),d0
    cmp.w 4(a4),d0
    beq lead_flight
    move.w d0,4(a4)
    subi.w #20,d0
    lea $400000+185*32,a1
    tst.w d7
    beq palette_recoil
    lea $400000+210*32,a1
    addq.w #2,d0

palette_recoil:
    lea EDGES_LEAD,a0
    move.w d0,d1
    mulu #224,d1
    adda.w d1,a0
    moveq #55,d2
    bsr word_optical
    lea FRAMES_LEAD,a0
    mulu #576,d0
    adda.w d0,a0
    move.w d5,d3
    addi.w #40,d3
    move.w d3,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    moveq #11,d2

height_recoil:
    move.w #(496-10)*128+12,DATA
    dbra d2,height_recoil
    lsl.w #6,d3
    moveq #11,d1

strip_recoil:
    move.w d3,ADDR
    moveq #23,d2

word_recoil:
    move.w (a0)+,DATA
    dbra d2,word_recoil
    addi.w #64,d3
    dbra d1,strip_recoil
    bra lead_flight

lead_fixed:
    tst.w 4(a4)
    bgt place_frame

lead_flight:
    move.w FLASH(a5),d3
    subi.w #83,d3
    bcs do_return
    cmpi.w #AGES_LEAD+19,d3
    bhi do_return
    lea TEMP+128,a3
    lea IMPACTS1,a1
    moveq #2,d6
    move.w #1,$2ffff0
    tst.w d7
    beq column_lead
    lea TEMP,a3
    lea IMPACTS2,a1
    moveq #-2,d6
    move.w #2,$2ffff0

column_lead:
    lea FLIGHTS_LEAD,a2
    addi.w #52,d5
    moveq #19,d7

line_lead:
    cmpi.w #AGES_LEAD,d3
    bhi next_lead
    beq hide_lead
    tst.w (a1)
    beq next_lead
    move.l a2,a0
    move.w d3,d0
    mulu #STRIDE_LEAD,d0
    adda.w d0,a0
    move.w (a3),d0
    mulu #3,d0
    subq.w #4,d0
    bsr face_lead
    move.w 4(a0),d1
    andi.w #127,d1
    beq face_entire
    tst.w -4(a1)
    beq face_entire
    move.w -4(a3),d4
    sub.w (a3),d4
    beq face_aligned
    cmp.w d6,d4
    bne face_entire
    lsr.w #3,d1
    bra face_masked

face_aligned:
    andi.w #7,d1

face_masked:
    add.w d1,d0

face_entire:
    bsr display_face
    bra next_lead

hide_lead:
    move.w d5,d1
    addi.w #$8200,d1
    move.w d1,ADDR
    move.w #0,DATA

next_lead:
    adda.w #RANK_LEAD,a2
    addq.w #4,a1
    addq.w #4,a3
    addq.w #1,d5
    subq.w #1,d3
    bcs end_lead
    dbra d7,line_lead

end_lead:
    move.w #0,$2ffff0
    rts

flight_lead_initial:
    cmpi.w #AGES_LEAD,d3
    bcc mask_piece
    move.w #1,$2ffff0
    cmpi.w #PROJ1+52,d5
    beq begin_lead
    move.w #2,$2ffff0

begin_lead:
    cmpi.w #13,2(a1)
    beq fragments_front
    cmpi.w #1,2(a1)
    bne fragments_in_place

fragments_front:
    addi.w #56,d5

fragments_in_place:
    move.w d3,d4
    mulu #STRIDE_LEAD,d4
    lea 64(a1),a3
    move.l a3,a4
    move.w d7,d6
    addq.w #4,a1

fragment_lead:
    moveq #0,d0
    move.w (a1)+,d0
    add.w d4,d0
    move.l #BROKEN_LEAD,d1
    add.l d0,d1
    move.l d1,a0
    move.w (a1)+,d0
    bsr face_lead
    move.w 4(a0),d1
    andi.w #127,d1
    lsl.w #2,d1
    add.w d7,d1
    move.w d1,(a3)+
    move.w d0,(a3)+
    move.w 4(a0),(a3)+
    move.w 6(a0),(a3)+
    move.w d2,(a3)+
    addq.w #4,a1
    dbra d7,fragment_lead
    cmpi.w #13,-62(a4)
    bne sort_cubes
    move.w #6,$2ffff0
    jsr CODE_CHARGES+54
    tst.w d0
    beq end_lead

sort_cubes:
    move.l a4,a0
    move.w d5,d4
    move.w d6,d7

order_fragment:
    move.w (a0),d0
    move.l a4,a1
    move.w d6,d3
    move.w d4,d5

compare_fragment:
    cmp.w (a1),d0
    bls other_fragment
    addq.w #1,d5

other_fragment:
    adda.w #10,a1
    dbra d3,compare_fragment
    move.w 8(a0),d2
    cmpi.w #13,VIEW(a5)
    bne cube_charge
    move.w #6,$2ffff0
    jsr CODE_CHARGES+48
    bra cube_ordinary

cube_charge:
    cmpi.w #1,VIEW(a5)
    bne cube_ordinary
    move.w #6,$2ffff0
    jsr CODE_CHARGES+24

cube_ordinary:
    move.w 2(a0),d0
    bsr display_face
    adda.w #10,a0
    dbra d7,order_fragment
    bra end_lead

face_lead:
    moveq #0,d2
    move.w (a0),d2
    adda.w d0,a0
    move.w 2(a1),d0
    mulu d3,d0
    add.l d2,d0
    swap d0
    add.w (a0),d0
    move.w (a1),d2
    andi.w #$ff00,d2
    ori.w #112,d2
    subq.w #2,a0
    rts
