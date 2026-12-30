; Falling piece palettes, locked blocks and ghost projections.

; @timing fixed

light_items:
    move.l ELAPSED,d4
    addq.l #1,d4
    divu #29,d4
    swap d4
    mulu #272,d4
    lea PULSE+248,a0
    adda.w d4,a0
    move.w (a0)+,d1
    move.w (a0)+,d2
    move.w (a0)+,d3
    move.w d1,PAL_OBJ2
    move.w d2,PAL_OBJ2+2
    move.w d3,PAL_OBJ2+4
    move.w d1,PAL_OBJ3
    move.w d2,PAL_OBJ3+2
    move.w d3,PAL_OBJ3+4
    move.w d1,PAL_OBJ4
    move.w d2,PAL_OBJ4+2
    move.w d3,PAL_OBJ4+4
    move.w d1,PAL_OBJ5
    move.w d2,PAL_OBJ5+2
    move.w d3,PAL_OBJ5+4
    move.w d1,PAL_OBJ6
    move.w d2,PAL_OBJ6+2
    move.w d3,PAL_OBJ6+4
    move.w d1,PAL_OBJ7
    move.w d2,PAL_OBJ7+2
    move.w d3,PAL_OBJ7+4
    move.w d1,PAL_OBJ8
    move.w d2,PAL_OBJ8+2
    move.w d3,PAL_OBJ8+4
    move.w d4,$100158
    rts

well:
    cmpi.w #8,ACTIVE(a5)
    beq light_pair
    cmpi.w #1,VIEW(a5)
    beq well_fixed
    cmpi.w #13,VIEW(a5)
    beq well_fixed
    cmpi.w #11,VIEW(a5)
    beq well_fixed
    cmpi.w #14,VIEW(a5)
    bne well_normal

well_fixed:
    bsr stillness
    beq do_return

well_normal:
    tst.w END_NEGA(a5)
    beq check_stack
    tst.w DEFER(a5)
    beq check_stack
    cmpi.w #5,END_NEGA(a5)
    bcs check_stack
    cmpi.w #100,PH(a5)
    beq do_return
    cmpi.w #10,PH(a5)
    beq do_return
RELIEF_STABLE = $2000+800

check_stack:
    cmpi.w #40,PH(a5)
    bne refresh
    tst.w NEXTMARK(a5)
    bne refresh
    cmpi.w #5,VIEW(a5)
    bne stack_with_effect
    tst.w RELIEF_STABLE(a5)
    bne do_return
    bra refresh

stack_with_effect:
    tst.w VIEW(a5)
    bne refresh
    cmpi.w #40,WAIT(a5)
    bcs do_return
    bsr compose_screen

refresh:
    cmpi.w #6,VIEW(a5)
    beq grid_field
    cmpi.w #15,VIEW(a5)
    bne refresh_exchange
    tst.w FLASH(a5)
    bne grid_fall
    bra refresh_moving

refresh_exchange:
    cmpi.w #17,VIEW(a5)
    beq exchange_still
    cmpi.w #17,ACTIVE(a5)
    bne refresh_moving

exchange_still:
    bsr age_exchange
    subi.w #51,d6
    cmpi.w #19,d6
    bhi refresh_moving
    lea DATA,a1
    move.w #1,INC
    move.w #BLOCKS1*64,d5
    cmpi.w #$7046,d7
    beq selection_grid
    move.w #BLOCKS2*64,d5
    bra selection_grid

refresh_moving:
    cmpi.w #22,VIEW(a5)
    beq do_return
    cmpi.w #3,VIEW(a5)
    beq do_return
    cmpi.w #18,VIEW(a5)
    beq do_return
    move.w #1,INC
    cmpi.w #13,VIEW(a5)
    beq edge_series
    cmpi.w #14,VIEW(a5)
    bne top_done

edge_series:
    cmpi.w #49,FLASH(a5)
    bcs top_done
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+12
    move.w #0,$2ffff0

top_done:
    lea DATA,a1
    cmpi.w #$7386,d7
    beq palette_right
    lea PAL_ACTIVE1,a2
    lea PAL_SHADOW1,a3
    lea PAL_NEXT1,a4
    bra palette_cell

palette_right:
    lea PAL_ACTIVE2,a2
    lea PAL_SHADOW2,a3
    lea PAL_NEXT2,a4

palette_cell:
    move.w PI(a5),d0
    move.w SPECIAL(a5),d3
    bsr shade_special
    subq.w #2,d0
    bcs palette_preview
    mulu #1088,d0
    jsr op_grey_palette
    tst.w MARK(a5)
    beq colors_current
    lea SHADES_OBJ,a0

colors_current:
    adda.w d0,a0
    move.l a0,d2
    move.w LD(a5),d1
    cmpi.w #30,d1
    bls op_clamp_lock
    moveq #30,d1

op_clamp_lock:
    cmpi.w #30,PH(a5)
    bne lighting
    moveq #0,d1
    cmpi.w #1,WAIT(a5)
    bne lighting
    moveq #31,d1

lighting:
    lsl.w #5,d1
    adda.w d1,a0
    moveq #7,d0

copy_active:
    move.w (a0)+,(a2)+
    dbra d0,copy_active
    tst.w MARK(a5)
    bne shard_item
    move.w (a0)+,(a2)+
    bra palette_ghost

shard_item:
    lea PULSE,a0
    adda.w $100158,a0
    lsr.w #2,d1
    adda.w d1,a0
    move.w (a0)+,(a2)+
    move.w (a0)+,(a2)+
    move.w (a0)+,(a2)+

palette_ghost:
    cmpi.w #$240,SPECIAL(a5)
    bne ghost_same
    move.w TONE_SHADOW(a5),d0
    subq.w #2,d0
    bcs ghost_same
    mulu #1088,d0
    jsr op_grey_palette
    adda.w d0,a0
    move.l a0,d2

ghost_same:
    move.l d2,a0
    adda.w #1024,a0
    moveq #7,d0

copy_shadow:
    move.w (a0)+,(a3)+
    dbra d0,copy_shadow
    tst.w MARK(a5)
    bne shard_ghost
    move.w (a0)+,(a3)+
    bra palette_preview

shard_ghost:
    lea PULSE+256,a0
    adda.w $100158,a0
    move.w (a0)+,(a3)+
    move.w (a0)+,(a3)+
    move.w (a0)+,(a3)+

palette_preview:
    cmpi.w #$250,RESERVED(a5)
    bne selection_preview
    tst.b TWENTY
    beq selection_preview
    lea NEXT_OR,a0
    move.w (a0)+,22(a4)
    move.w (a0)+,26(a4)
    move.w (a0)+,28(a4)

selection_preview:
    move.w NX(a5),d0
    move.w RESERVED(a5),d3
    cmpi.w #$240,d3
    bne normal_next
    move.w TONE_NEXT(a5),d3
    bsr shade_check
    bra next_next

normal_next:
    bsr shade_special

next_next:
    subq.w #2,d0
    mulu #1088,d0
    jsr op_grey_next
    tst.w NEXTMARK(a5)
    beq preview_ordinary
    lea SHADES_OBJ+1056,a0

preview_ordinary:
    adda.w d0,a0
    moveq #7,d0

copy_next:
    move.w (a0)+,(a4)+
    dbra d0,copy_next
    tst.w NEXTMARK(a5)
    bne shard_next
    move.w (a0)+,(a4)+
    move.w (a0)+,(a4)+
    bra place_preview

shard_next:
    lea PULSE+264,a0
    adda.w $100158,a0
    move.w (a0)+,(a4)+
    move.w (a0)+,(a4)+
    move.w (a0)+,(a4)+

place_preview:
    lea PAL_NEXT1,a0
    lea REF_NEXT1,a2
    cmpi.w #$7386,d7
    bne bases_preview
    lea PAL_NEXT2,a0
    lea REF_NEXT2,a2

bases_preview:
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.w (a0),(a2)
    move.w #BLOCKS1,d1
    lea COORD_SOLO,a0
    lea PREVIEW_SOLO,a4
    cmpi.b #2,PLAYERS
    bne place_grid
    cmpi.w #$7386,d7
    beq grid_right
    lea COORD_LEFT,a0
    lea PREVIEW_LEFT,a4
    bra place_grid

grid_right:
    move.w #BLOCKS2,d1
    lea COORD_RIGHT,a0
    lea PREVIEW_RIGHT,a4

place_grid:
    cmpi.w #20,VIEW(a5)
    bcc place_recoil

positions_fixed:
    move.w d1,d0
    addi.w #$8400,d0
    move.w d0,ADDR
    moveq #24,d2

xcoords:
    move.w (a0)+,(a1)
    dbra d2,xcoords
    subi.w #$200,d0
    move.w d0,ADDR
    jsr MG_REDUCED+20

ycoords:
    move.w (a0)+,(a1)
    dbra d2,ycoords
    lsl.w #6,d1
    move.w d1,d5
    cmpi.w #$250,RESERVED(a5)
    beq large_preview
    tst.l $10e400
    beq size_normal
    move.w #$8200+PROJ1+80,d0
    lea $10e400,a2
    cmpi.w #BLOCKS1*64,d5
    beq after_double
    addi.w #PROJ2-PROJ1,d0
    addq.w #2,a2

after_double:
    tst.w (a2)
    beq size_normal
    clr.w (a2)
    move.w d0,ADDR
    moveq #4,d2
    moveq #0,d0

remove_giant:
    move.w d0,(a1)
    dbra d2,remove_giant
    cmpi.w #BLOCKS1*64,d5
    bne end_double_right
    move.w #$7000,PAL_NEXT1+24
    bra size_normal

end_double_right:
    move.w #$7000,PAL_NEXT2+24

size_normal:
    tst.b TWENTY
    bne after_input
    cmpi.w #$250,SPECIAL(a5)
    beq charge_in_game
    cmpi.w #$220,SPECIAL(a5)
    bne after_input

charge_in_game:
    cmpi.w #5,VIEW(a5)
    beq begin_input
    tst.w END_NEGA(a5)
    beq after_input

begin_input:
    move.w #6,$2ffff0
    jsr CODE_CHARGES+30
    move.w #0,$2ffff0

after_input:
    move.w NEXTMARK(a5),d0
    bne preview_with_pattern
    cmpi.w #$220,RESERVED(a5)
    beq mark_hard
    cmpi.w #1,VIEW(a5)
    beq preview_morph
    cmpi.w #13,VIEW(a5)
    beq preview_morph
    cmpi.w #11,VIEW(a5)
    beq preview_morph
    cmpi.w #14,VIEW(a5)
    beq preview_morph
    cmpi.w #5,VIEW(a5)
    beq preview_morph
    cmpi.w #4,VIEW(a5)
    beq preview_morph
    tst.w END_NEGA(a5)
    beq preview_without_item

preview_morph:
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+30
    bsr preview_without_item
    move.w #0,$2ffff0
    rts

mark_hard:
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+30
    move.w #6,$2ffff0
    jsr CODE_CHARGES+6
    move.w #0,$2ffff0
    rts

preview_with_pattern:
    lea MARKS1,a4
    cmpi.w #BLOCKS1*64,d5
    beq preview_with_item
    lea MARKS2,a4

preview_with_item:
    subq.w #1,d0
    mulu #168,d0
    adda.w d0,a4

preview_without_item:
    addi.w #1280,d1
    move.w NX(a5),d0
    subq.w #2,d0
    mulu #24,d0
    adda.w d0,a4
    moveq #2,d2

preview_col:
    move.w d1,ADDR
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    addi.w #64,d1
    dbra d2,preview_col
    bra selection_grid

large_preview:
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+30
    move.w #6,$2ffff0
    jsr CODE_CHARGES
    move.w #0,$2ffff0
    rts

place_double:
    addi.w #$8400,d0
    move.w d0,ADDR
    moveq #4,d2

large_x:
    move.w (a4)+,(a1)
    dbra d2,large_x
    subi.w #$200,d0
    move.w d0,ADDR
    moveq #4,d2

large_y:
    move.w (a4)+,(a1)
    dbra d2,large_y
    addi.w #1280,d1
    move.w NX(a5),d0
    subq.w #2,d0
    mulu #60,d0
    adda.w d0,a4
    moveq #4,d2

large_col:
    move.w d1,ADDR
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    move.w (a4)+,(a1)
    addi.w #64,d1
    dbra d2,large_col

selection_grid:
    move.l a5,a0
    adda.w #$2000,a0
    tst.w NUM(a5)
    bne copy_grid
    jmp MG_REDUCED

copy_grid:
    cmpi.w #40,PH(a5)
    beq grid_short
    cmpi.w #50,PH(a5)
    beq grid_short
    moveq #19,d2

copy_column:
    move.w d5,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addi.w #64,d5
    dbra d2,copy_column
    move.w #32,INC
    rts

grid_short:
    lea STACK1,a4
    lea CELL_STACK,a3
    cmpi.w #BLOCKS1*64,d5
    beq begin_short
    lea STACK2,a4
    lea CELL_STACK+800,a3

begin_short:
    move.l a4,-4(a4)
    move.l a3,d7
    move.w d5,d3
    lsr.w #6,d3
    addi.w #$8200,d3
    moveq #19,d4

column_short:
    lea 40(a0),a2
    move.w #(496-31)*128,d6
    btst #0,d4
    bne limit_high
    subi.w #1024,d6

limit_high:
    moveq #10,d2

lookup_top:
    tst.w (a0)
    bne limit_low
    addq.w #4,a0
    subi.w #2048,d6
    subq.w #1,d2
    bne lookup_top
    moveq #0,d6
    bra write_height

limit_low:
    move.l a2,a3

lookup_bottom:
    tst.w -4(a3)
    bne short_prepare
    subq.w #4,a3
    subq.w #1,d2
    bra lookup_bottom

short_prepare:
    add.w d2,d6
    move.w d5,ADDR
    subq.w #1,d2
    move.l a0,d0
    andi.w #1023,d0
    move.l d7,a3
    adda.w d0,a3
    move.w d5,d1
    addq.w #1,d1

short_transfer:
    tst.w (a0)
    beq short_next
    move.w 2(a0),d0
    cmpi.w #14*256,d0
    beq stack_visible
    cmpi.w #2*256,d0
    bcs short_next
    cmpi.w #8*256,d0
    bhi short_next

stack_visible:
    move.w d1,(a4)+
    move.w (a3),(a4)+
    move.w d0,(a4)+

short_next:
    addq.w #4,a3
    addq.w #2,d1
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    dbra d2,short_transfer

write_height:
    move.w d3,ADDR
    move.w d6,(a1)
    move.l a2,a0
    addi.w #64,d5
    addq.w #1,d3
    dbra d4,column_short
    clr.w (a4)
    move.w #32,INC
    rts

stillness:
    move.w FLASH(a5),d0
    subq.w #2,d0
    cmpi.w #14,VIEW(a5)
    beq duration_morph
    cmpi.w #58,d0
    bra end_stillness

duration_morph:
    cmpi.w #48,d0

end_stillness:
    bcc again_moving
    tst.w NEXTMARK(a5)
    rts

again_moving:
    moveq #1,d0
    rts

refresh_pair:
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+24
    move.w #0,$2ffff0
    tst.w d0
    rts

light_pair:
    bsr refresh_pair
    bne light_pair_local
    bsr well_normal

light_pair_local:
    cmpi.w #$7046,d7
    beq do_return

place_pair:
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+18
    move.w #0,$2ffff0
    move.w #32,INC
    rts

shade_special:
    tst.w d3
    beq do_return
    cmpi.w #$210,d3
    bne shade_hard
    moveq #9,d0
    rts

shade_hard:
    cmpi.w #$220,d3
    bne shade_randomized
    moveq #10,d0
    rts

shade_randomized:
    cmpi.w #$240,d3
    bne do_return
    move.w TONE_PIECE(a5),d3

shade_check:
    cmpi.w #2,d3
    bcs do_return
    cmpi.w #8,d3
    bhi do_return
    move.w d3,d0
    rts
; @timing relax

compose_grid:
    cmpi.w #8,ACTIVE(a5)
    bne target_morph
    bsr refresh_pair
    bne do_return

target_morph:
    cmpi.w #1,VIEW(a5)
    beq target_fixed
    cmpi.w #13,VIEW(a5)
    beq target_fixed
    cmpi.w #11,VIEW(a5)
    beq target_fixed
    cmpi.w #14,VIEW(a5)
    bne target_ordinary

target_fixed:
    bsr stillness
    beq do_return

target_ordinary:
    cmpi.w #60,PH(a5)
    bne target_active
    cmpi.w #5,VIEW(a5)
    bne target_active
    tst.w END_NEGA(a5)
    bne target_active
    cmpi.w #4,ANIM(a5)
    bcs target_active
    move.w ACTIVE(a5),d0
    cmpi.w #11,d0
    beq check_rain
    cmpi.w #14,d0
    bne target_active

check_rain:
    move.l FOE(a5),a0
    cmp.w VIEW(a0),d0
    bne target_active
    cmpi.w #100,PH(a0)
    beq do_return

target_active:
    cmpi.w #5,VIEW(a5)
    beq check_relief
    cmpi.w #4,VIEW(a5)
    bne normal_grid
    cmpi.w #5,ACTIVE(a5)
    bhi normal_grid

check_relief:
    clr.w RELIEF_STABLE(a5)
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+36
    move.w #0,$2ffff0
    tst.w d0
    bne do_return

normal_grid:
    cmpi.w #40,PH(a5)
    bne compose_screen
    tst.w NEXTMARK(a5)
    bne compose_screen
    tst.w VIEW(a5)
    bne compose_screen
    cmpi.w #6,END_NEGA(a5)
    bne do_return

compose_screen:
    cmpi.w #22,VIEW(a5)
    beq compose_half
    cmpi.w #20,VIEW(a5)
    bcc compose_recoil
    cmpi.w #3,VIEW(a5)
    beq compose_moving
    cmpi.w #18,VIEW(a5)
    beq compose_moving
    move.l a5,a4
    adda.w #$2000,a4
    lea GRID_SOLO,a2
    cmpi.b #2,PLAYERS
    beq compose_two
    tst.w END_AGE
    beq compose_blocks
    cmpi.w #110,PH(a5)
    bcs compose_blocks
    lea ROW+642(a5),a0
    moveq #9,d6

end_column:
    moveq #1,d2

end_parity:
    moveq #9,d4

end_cell:
    move.l (a2)+,a3
    move.w (a0),d0
    andi.w #15,d0
    lsl.w #2,d0
    move.l (a3,d0.w),(a4)+
    adda.w #-64,a0
    dbra d4,end_cell
    adda.w #608,a0
    dbra d2,end_parity
    adda.w #66,a0
    dbra d6,end_column
    bra reflection_opponent

compose_two:
    lea GRID_LEFT,a2
    cmpi.w #$7386,d7
    bne grid_verdict
    lea GRID_RIGHT,a2

grid_verdict:
    cmpi.w #110,PH(a5)
    bcs compose_blocks
    tst.w END_NEGA(a5)
    bne compose_blocks
    lea ROW+642(a5),a0
    moveq #9,d6
    bra end_column

compose_blocks:
    moveq #0,d5
    cmpi.w #6,VIEW(a5)
    beq compose_field
    cmpi.w #5,VIEW(a5)
    beq prepare_nega
    cmpi.w #4,VIEW(a5)
    beq prepare_nega
    cmpi.w #15,VIEW(a5)
    beq compose_fall
    cmpi.w #1,VIEW(a5)
    beq prepare_nega
    cmpi.w #13,VIEW(a5)
    beq prepare_nega
    cmpi.w #11,VIEW(a5)
    beq prepare_nega
    cmpi.w #14,VIEW(a5)
    beq prepare_nega
    cmpi.w #2,VIEW(a5)
    beq prepare_nega
    tst.w END_NEGA(a5)
    bne prepare_nega
    cmpi.w #16,VIEW(a5)
    beq compose_xray
    cmpi.w #17,VIEW(a5)
    beq prepare_nega
    cmpi.w #17,ACTIVE(a5)
    beq prepare_nega

begin_blocks:
    move.l a6,-(a7)
    jsr $64000
    move.l (a7)+,a6
    bra block_end

block_col:
    moveq #1,d2

block_parity:
    moveq #9,d4

block_rank:
    move.l (a2)+,a3
    bsr cell_complete
    bra block_next

cell_complete:
    move.w (a0),d0
    beq cell_hollow
    andi.w #$fff,d0
    cmpi.w #8,d0
    bls block_normal
    cmpi.w #256,d0
    bcc block_special
    tst.w MARK(a5)
    beq block_empty
    move.w d0,d3
    move.w MARK(a5),d0
    ori.w #$800,d0
    btst #4,d3
    beq block_mark_moving
    ori.w #64,d0

block_mark_moving:
    btst #7,d3
    beq block_empty
    ori.w #32,d0
    bra block_empty

block_special:
    btst #10,d0
    bne block_with_item
    move.w d0,d3
    andi.w #$f0,d3
    cmpi.w #$10,d3
    bne block_hard
    moveq #1,d0
    bra block_normal

block_hard:
    cmpi.w #$20,d3
    bne block_classic
    moveq #9,d0
    bra block_normal

block_classic:
    andi.w #15,d0
    bra block_normal

block_with_item:
    andi.w #$dff,d0
    tst.b -2(a0)
    bne block_top_item
    ori.w #512,d0

block_top_item:
    tst.b 32(a0)
    bne block_icon
    ori.w #2048,d0

block_icon:
    jsr VIEW_ICON
    btst #1,(a0)
    beq pattern_resolved
    swap d0
    move.w d0,(a4)+
    move.w #190*256,d0
    cmpi.w #$7046,d7
    beq icon_del
    move.w #216*256,d0

icon_del:
    move.w d0,(a4)+
    rts

block_normal:
    tst.b -2(a0)
    bne block_top
    ori.w #16,d0

block_top:
    tst.b 32(a0)
    bne block_index
    ori.w #32,d0
    bra block_index

cell_hollow:
    tst.w d5
    bne hollow_nega

block_empty:
    tst.b -2(a0)
    beq empty_top
    cmpi.b #$ff,-2(a0)
    beq empty_top
    ori.w #256,d0

empty_top:
    tst.b 32(a0)
    beq index_moving
    ori.w #512,d0

index_moving:
    jsr VIEW_ICON

pattern_resolved:
    move.l d0,(a4)+
    rts

block_index:
    lsl.w #2,d0
    adda.w d0,a3
    move.l (a3),(a4)+
    rts

block_next:
    adda.w #-64,a0
    dbra d4,block_rank
    adda.w #608,a0
    dbra d2,block_parity
    adda.w #66,a0
    dbra d6,block_col

block_end:
    tst.w d5
    beq reflection_opponent
    move.w #0,$2ffff0
    bra reflection_opponent

hide_grid:
    move.w #1,INC
    move.w #$8200+BLOCKS1,d0
    cmpi.w #PROJ1,d5
    beq mask_columns
    move.w #$8200+BLOCKS2,d0

mask_columns:
    move.w d0,ADDR
    moveq #24,d0
    moveq #0,d1

mask_col:
    move.w d1,(a1)
    dbra d0,mask_col
    move.w #32,INC
    rts
