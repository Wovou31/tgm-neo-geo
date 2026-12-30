; Schedule Z80 commands, sound effects and end-of-game particles.

; @timing fixed
    bra audio_turn
    bra audio_launch
    bra audio_piece
    bra audio_lines
    bra audio_bravo
    bra audio_danger
    bra audio_item
    bra audio_phase
    bra cycle_particles
    bra audio_compaction
; @timing relax
SO_END = $1001c8
SO_GRADE = $1001ca
SO_VOLLEYS = $1001cc
FIREWORKS_MANUAL = $100050
SO_DATE = $1001ce

audio_turn:
    tst.b CABINET
    beq audio_game
    tst.b $10fd82
    beq.s audio_demo
    tst.w SO_COIN
    beq.s audio_balance
    subq.w #1,SO_COIN
    beq.s audio_cue
    move.b $320001,d0
    andi.b #3,d0
    cmpi.b #3,d0
    bne.s audio_balance

audio_cue:
    clr.w SO_COIN
    moveq #23,d0
    jsr sound

audio_balance:
    jsr coin_bios
    beq.s audio_demo
    tst.b PLAYERS
    beq.s audio_credit
    tst.w SO_COIN
    beq.s audio_wait
    moveq #23,d0
    jsr sound

audio_wait:
    move.w #8,SO_COIN
    bra.s audio_demo

audio_credit:
    moveq #4,d0
    jsr sound
    moveq #23,d0
    jsr sound

audio_demo:
    tst.b PLAYERS
    bne.s audio_game
    tst.b CFG_DEMO
    bne audio_return
    tst.w WITH_PIECE
    bne audio_return
    move.w TURN,d1
    cmpi.w #612,d1
    bne.s cue_read
    clr.w SO_INDEX

cue_read:
    lea dates_sound,a0
    move.w SO_INDEX,d0
    cmp.w (a0,d0.w),d1
    bne audio_return
    addq.w #2,SO_INDEX
    lsr.w #1,d0
    lea orders_sound,a0
    move.b (a0,d0.w),d0
    jsr sound
    bra.s cue_read

audio_game:
    tst.b PLAYERS
    beq audio_return
    tst.b FINISH
    bne audio_end
    move.w COUNTIN,d0
    bne audio_count
    cmpi.b #2,PLAYERS
    beq audio_return
    tst.w PAUSE_S9
    beq.s music_solo
    subq.w #1,PAUSE_S9
    bne audio_return
    lea J1,a5
    bsr sections

music_solo:
    move.w J1+LV,d1
    cmpi.w #490,d1
    bcs audio_return
    cmpi.w #500,d1
    bcc.s music_speed
    tst.b SO_MUSIC
    bne audio_return
    move.b #1,SO_MUSIC
    moveq #6,d0
    jmp sound

music_speed:
    cmpi.w #999,d1
    bcc.s music_final
    cmpi.b #2,SO_MUSIC
    bcc audio_return
    move.b #2,SO_MUSIC
    moveq #69,d0
    jmp sound

music_final:
    cmpi.b #3,SO_MUSIC
    beq.s bell_end
    move.b #3,SO_MUSIC
    tst.w END_GM
    beq.s begin_volley
    clr.w SO_VOLLEYS
    move.w #3074,SO_CLICK
    bra.s launch_credits

begin_volley:
    jsr empty_pairs
    clr.w FIREWORKS_MANUAL
    move.w #61,SO_CLICK
    move.w #13,SO_VOLLEYS
    move.l RNGFX,END_DRAW

launch_credits:
    moveq #70,d0
    jmp sound

bell_end:
    moveq #0,d6
    tst.w END_GM
    bne.s bell_count
    tst.w SO_VOLLEYS
    beq.s bell_count
    move.l END_DRAW,d0
    jsr generate
    cmpi.w #2,END_AGE
    beq.s end_point_fixed
    jsr generate

end_point_fixed:
    move.w END_AFTER,d6
    clr.w END_AFTER
    move.l d0,END_DRAW
    cmpi.w #62,END_AGE
    bls.s bell_count
    move.b EDGE,d0
    cmpi.b #2,REGISTERED
    bne.s end_key
    move.b EDGE+1,d0

end_key:
    andi.b #$3f,d0
    beq.s bell_count
    move.w #1,FIREWORKS_MANUAL
    addq.w #1,END_BUTTONS
    cmpi.w #10,END_BUTTONS
    bcs.s bell_count
    clr.w END_BUTTONS
    bsr.s end_pair_local

bell_count:
    tst.w SO_CLICK
    beq.s end_shuffle
    subq.w #1,SO_CLICK
    bne.s end_shuffle
    tst.w SO_VOLLEYS
    beq last_burst
    move.w #50,SO_CLICK
    subq.w #1,SO_VOLLEYS
    beq.s volley_final
    cmpi.w #12,SO_VOLLEYS
    bne.s end_automatic
    moveq #28,d0
    jmp sound

volley_final:
    move.w #107,SO_CLICK

end_automatic:
    bsr.s end_pair_local

end_shuffle:
    tst.w d6
    beq.s end_draw_done
    move.l END_DRAW,d0

draw_auxiliary:
    jsr generate
    jsr generate
    subq.w #1,d6
    bne.s draw_auxiliary
    move.l d0,END_DRAW

end_draw_done:
    rts

end_pair_local:
    move.w END_AGE,d5
    jsr assign_pair
    cmp.w d7,d1
    bcc.s end_cues
    bsr.s end_shuffle

end_cues:
    addq.w #1,END_AFTER
    move.l END_DRAW,SO_RANDOM
    moveq #0,d4
    lea firecrackers_win,a0
    tst.w FIREWORKS_MANUAL
    bne.s fire_manual
    lea firecrackers_spaced,a0

fire_manual:
    bsr pair_with_level
    move.l SO_RANDOM,END_DRAW
    move.w END_SHARD,d0
    eori.w #2,d0
    move.w d0,END_SHARD
    lea END_ROCKETS,a0
    move.w #64,(a0,d0.w)
    lea END_COLORS,a0
    move.w d4,(a0,d0.w)
    rts

last_burst:
    moveq #25,d0
    jmp sound

audio_return:
    rts

audio_launch:
    clr.b SO_MUSIC
    clr.l SO_TOP
    clr.l SO_CLICK
    clr.l SO_GRADE
    clr.l SO_VOLLEYS
    clr.w AGE_GRADE
    clr.w PAUSE_S9
    move.l #-1,POSE_REFLECTION
    moveq #7,d0
    jsr sound
    cmpi.b #2,PLAYERS
    beq launch_duel
    bsr empty_particles
    moveq #68,d0
    jsr sound
    cmpi.w #169,COUNTIN
    beq audio_return
    bra signal_ready

launch_duel:
    moveq #4,d0
    jsr sound
    moveq #65,d0
    jsr sound
    cmpi.w #220,COUNTIN
    bcc audio_return

signal_new:
    moveq #41,d0
    jmp sound

audio_count:
    cmpi.b #2,PLAYERS
    beq count_duel
    cmpi.w #142,d0
    beq signal_ready
    cmpi.w #58,d0
    bne audio_return
    moveq #49,d0
    jmp sound

count_duel:
    moveq #0,d1
    move.w #214,d1
    cmpi.w #2,MG_FIRST
    bne count_challenge
    subq.w #1,d1

count_challenge:
    cmp.w d1,d0
    beq signal_new
    cmpi.w #101,d0
    bne count_go

signal_ready:
    moveq #48,d0
    jmp sound

count_go:
    cmpi.w #31,d0
    bne audio_return
    moveq #49,d0
    jsr sound
    moveq #67,d0
    jmp sound

audio_end:
    addq.w #1,SO_END
    move.w SO_END,d1
    cmpi.w #3,d1
    bne end_waiting
    moveq #5,d0
    cmpi.b #2,PLAYERS
    bne end_stop
    moveq #7,d0

end_stop:
    jmp sound

end_waiting:
    cmpi.b #2,PLAYERS
    beq ovation
    cmpi.w #107,d1
    bne sound_lost
    cmpi.w #1,END_COUNTDOWN
    bne audio_return
    moveq #71,d0
    jmp sound

sound_lost:
    cmpi.w #108,d1
    bne audio_return
    cmpi.w #2,END_COUNTDOWN
    beq last_burst
    moveq #66,d0
    jmp sound

ovation:
    cmpi.w #202,d1
    bne audio_return
    moveq #31,d0
    jmp sound

audio_piece:
    moveq #47,d0
    tst.w MARK(a5)
    bne intro_piece
    lea cue,a0
    move.w NX(a5),d0
    move.b (a0,d0.w),d0

intro_piece:
    jmp sound

cue:
    dc.b 0,0,40,37,38,35,36,34,39,0

audio_lines:
    cmpi.b #2,PLAYERS
    beq lines_two
    bsr create_particles

lines_two:
    lea SO_CONTINUE,a0
    cmpi.l #J1,FOE(a5)
    bne voice_line
    addq.w #1,a0

voice_line:
    tst.b (a0)
    beq stride_of_series
    clr.b (a0)
    moveq #25,d0
    cmpi.w #4,COUNT(a5)
    bcs voice_special
    moveq #28,d0
    bra voice_special

stride_of_series:
    cmpi.w #4,COUNT(a5)
    bcs sound_clear
    moveq #27,d0

voice_special:
    jsr sound
    cmpi.w #4,COUNT(a5)
    bcs sound_clear
    move.b #1,(a0)

sound_clear:
    moveq #22,d0
    jsr sound
    tst.w USED(a5)
    beq sections
    moveq #20,d0
    jsr sound

sections:
    cmpi.b #2,PLAYERS
    beq audio_return
    tst.w PAUSE_S9
    bne audio_return
    move.w 56(a5),d1
    cmp.w SO_GRADE,d1
    bls without_grade
    move.w d1,SO_GRADE
    move.w #1,AGE_GRADE
    moveq #45,d0
    cmpi.w #18,d1
    bne sound_promotion
    moveq #46,d0

sound_promotion:
    jsr sound

without_grade:
    moveq #0,d0
    move.w LV(a5),d0
    cmpi.w #999,d0
    bcc audio_return
    divu #100,d0
    swap d0
    cmp.w COUNT(a5),d0
    bcc audio_return
    moveq #43,d0
    jmp sound

audio_bravo:
    cmpi.b #2,PLAYERS
    bne create_rockets
    move.w FRAME+2,d0
    cmp.w SO_DATE,d0
    beq rockets
    move.w d0,SO_DATE
    move.l RNGFX,SO_RANDOM

rockets:
    lea firecrackers,a0

pair_with_level:
    bsr.s cue_rocket
    bra.s cue_rocket

rocket:
    lea firecrackers,a0

cue_rocket:
    move.l SO_RANDOM,d0
    jsr generate
    move.l d0,d1
    swap d1
    andi.w #7,d1
    lsl.w #3,d4
    add.w d1,d4

continue_rocket:
    jsr generate
    move.l d0,SO_RANDOM
    swap d0
    andi.w #7,d0
    move.b (a0,d0.w),d0
    jmp sound

firecrackers:
    dc.b 50,50,50,50,27,27,25,25

firecrackers_spaced:
    dc.b 60,60,60,60,61,61,62,62

audio_danger:
    lea ROW+16*32+2(a5),a0
    moveq #0,d0
    moveq #4,d2

alarm_rank:
    moveq #9,d1

alarm_col:
    tst.w (a0)+
    beq alarm_empty
    addq.w #1,d0

alarm_empty:
    dbra d1,alarm_col
    adda.w #12,a0
    dbra d2,alarm_rank
    lea SO_TOP,a0
    cmpi.l #J1,FOE(a5)
    bne compare_danger
    addq.w #1,a0

compare_danger:
    cmpi.b #10,d0
    bcc danger_real
    moveq #0,d0

danger_real:
    cmp.b (a0),d0
    beq audio_return
    move.b d0,(a0)
    move.b SO_TOP,d0
    cmp.b SO_TOP+1,d0
    bcc danger_plus
    move.b SO_TOP+1,d0

danger_plus:
    tst.b d0
    beq danger_stop
    addi.b #70,d0
    jmp sound

danger_stop:
    moveq #5,d0
    jmp sound

audio_item:
    cmpi.w #1,d7
    beq sound_target
    cmpi.w #11,d7
    beq sound_target
    cmpi.w #13,d7
    beq sound_target
    cmpi.w #14,d7
    bne audio_return

sound_target:
    moveq #29,d0
    jmp sound

audio_phase:
    move.w d7,d0
    add.w d0,d0
    lea functions_effects,a0
    move.w (a0,d0.w),d0
    adda.w d0,a0
    jmp (a0)

functions_effects:
    dc.w phase_silent-functions_effects,phase_silent-functions_effects,phase_nega-functions_effects,phase_silent-functions_effects
    dc.w phase_del-functions_effects,phase_del-functions_effects,phase_move-functions_effects,phase_move-functions_effects
    dc.w phase_pairs-functions_effects,phase_half-functions_effects,phase_shotgun-functions_effects,phase_silent-functions_effects
    dc.w phase_laser-functions_effects,phase_silent-functions_effects,phase_silent-functions_effects,phase_fall-functions_effects
    dc.w phase_xray-functions_effects,sound_exchange-functions_effects,phase_press-functions_effects

phase_silent:
    rts

phase_nega:
    cmpi.w #51,d6
    bcs phase_silent
    move.w FXHEIGHT(a5),d1
    beq phase_silent
    lsl.w #2,d1
    addq.w #1,d1
    moveq #0,d0
    move.w d6,d0
    subi.w #51,d0
    divu d1,d0
    cmpi.w #3,d0
    bcs stage_nega
    bhi phase_silent
    swap d0
    tst.w d0
    beq tick
    rts

stage_nega:
    swap d0
    andi.w #3,d0
    bne phase_silent

tick:
    moveq #21,d0
    jmp sound

phase_del:
    cmpi.w #23,d6
    bne descent_del
    moveq #32,d0
    jmp sound

descent_del:
    cmpi.w #5,d7
    bne phase_silent
    cmpi.w #83,d6
    beq crash
    rts

phase_move:
    cmpi.w #28,d6
    beq crash
    rts

phase_pairs:
    move.w DURATION(a5),d0
    subi.w #52,d0
    cmp.w d0,d6
    beq crash
    move.w d6,d0
    subq.w #1,d0
    cmpi.w #8,d0
    bcs phase_silent
    move.w FXHEIGHT(a5),d1
    addq.w #1,d1
    lsl.w #2,d1
    cmp.w d1,d0
    bhi phase_silent
    andi.w #7,d0
    beq tick
    rts

phase_half:
    cmpi.w #110,d6
    bne phase_silent

crash:
    moveq #19,d0
    jmp sound

phase_shotgun:
    cmpi.w #81,d6
    bne phase_silent
    moveq #44,d0
    jmp sound

phase_laser:
    cmpi.w #135,d6
    beq noise_laser
    cmpi.w #24,d6
    bcs phase_silent
    cmpi.w #104,d6
    bhi phase_silent
    move.w d6,d0
    andi.w #3,d0
    bne phase_silent
    moveq #42,d0
    jmp sound

noise_laser:
    moveq #30,d0
    jmp sound

phase_fall:
    tst.w DEFER(a5)
    bne phase_silent
    cmpi.w #37,d6
    bcs phase_silent
    moveq #0,d0
    move.w d6,d0
    subi.w #37,d0
    divu #18,d0
    swap d0
    tst.w d0
    beq crash
    rts

audio_compaction:
    cmpi.w #2,d6
    bcs crash
    moveq #22,d0
    jsr sound
    bra crash

phase_xray:
    cmpi.w #241,d6
    bhi phase_silent
    moveq #0,d0
    move.w d6,d0
    subq.w #1,d0
    divu #60,d0
    swap d0
    tst.w d0
    bne phase_silent
    moveq #33,d0
    jmp sound

sound_exchange:
    cmpi.w #50,d6
    bne phase_silent
    moveq #22,d0
    jmp sound

phase_press:
    cmpi.w #411,d6
    beq sound_target
    cmpi.w #1,d6
    bne phase_silent
    moveq #31,d0
    jmp sound
P_OCCUPIED = $109800
P_SHOWN = P_OCCUPIED+2
P_ALL_OF_CONTINUE = P_SHOWN+2
P_AFTER = P_ALL_OF_CONTINUE+2
P_ADD = P_AFTER+2
P_STACK = P_ADD+2
P_DURATION = P_STACK+106
P_OFFSET = P_DURATION+106

empty_particles:
    clr.l P_OCCUPIED
    clr.l P_ALL_OF_CONTINUE
    clr.w P_ADD
    clr.l P_OVERRUN
    lea P_STACK,a0
    lea P_DURATION,a1
    moveq #0,d0
    moveq #105,d1

init_particles:
    move.b d0,(a0)+
    clr.b 106(a1)
    clr.b (a1)+
    addq.w #1,d0
    dbra d1,init_particles
    rts

create_particles:
    lea P_STACK,a0
    move.w P_OCCUPIED,d0
    adda.w d0,a0
    lea P_DURATION,a1
    lea P_OFFSET,a2
    lea SHARDS1,a3
    move.w COUNT(a5),d7
    cmpi.w #4,d7
    bls number_shots
    moveq #4,d7

number_shots:
    subq.w #1,d7
    moveq #40,d4
    moveq #0,d3

lines_shots:
    moveq #0,d0
    move.w (a3),d0
    divu #3280,d0
    lsl.w #2,d0
    ori.b #128,d0
    moveq #9,d6

place_shots:
    move.b (a0)+,d3
    move.b d0,(a1,d3.w)
    move.b d4,(a2,d3.w)
    subq.w #4,d4
    dbra d6,place_shots
    adda.w #42,a3
    addi.w #82,d4
    dbra d7,lines_shots
    tst.w FULL(a5)
    beq particle_grade
    move.b (a0)+,d3
    move.w d3,P_SHOWN
    move.b #204,(a1,d3.w)

particle_grade:
    move.w 56(a5),d0
    cmp.w SO_GRADE,d0
    bls particle_places
    move.b (a0)+,d3
    move.b #57,(a1,d3.w)

particle_places:
    move.l a0,d0
    subi.l #P_STACK,d0
    move.w d0,P_OCCUPIED
    move.l RNGFX,d0
    lea durations_flight,a0
    lea SHARDS1,a3
    moveq #0,d3
    moveq #0,d4
    moveq #0,d5

draw_particle:
    move.b (a1,d3.w),d4
    tst.b (a2,d3.w)
    beq continue_particle
    andi.w #127,d4
    jsr generate
    move.l d0,d1
    swap d1
    andi.l #32767,d1
    divu #4608,d1
    swap d1
    move.b (a2,d3.w),d5
    clr.b (a2,d3.w)
    move.w d1,(a3,d5.w)
    move.w (a0,d4.w),d2
    addq.w #2,d4
    cmp.w (a0,d4.w),d1
    bcs store_duration
    addq.w #1,d2

store_duration:
    move.b d2,(a1,d3.w)

continue_particle:
    addq.w #1,d3
    cmpi.w #106,d3
    bcs draw_particle
    move.l d0,RNGFX
    rts

create_rockets:
    clr.l P_OVERRUN
    lea P_STACK,a0
    lea P_DURATION,a1
    move.w P_OCCUPIED,d0
    adda.w d0,a0
    moveq #0,d3
    moveq #1,d6

reserve_rocket:
    move.b (a0)+,d3
    cmp.w P_SHOWN,d3
    bcs reserve_after
    move.b #65,(a1,d3.w)
    addq.w #1,P_ALL_OF_CONTINUE
    bra next_launch

reserve_after:
    move.b #66,(a1,d3.w)
    addq.w #1,P_AFTER

next_launch:
    dbra d6,reserve_rocket
    addq.w #2,P_OCCUPIED
    cmpi.w #2,P_AFTER
    bcs launch_without_delay
    move.w #1,P_OVERRUN

launch_without_delay:
    rts

cycle_particles:
    tst.w P_OCCUPIED
    beq cycle_done
    move.w P_ALL_OF_CONTINUE,d6
    beq continue_volley
    move.l RNGFX,SO_RANDOM
    move.w P_TONE,d4
    subq.w #1,d6

volley_solo:
    bsr rocket
    dbra d6,volley_solo
    andi.w #63,d4
    move.w d4,P_TONE
    move.l SO_RANDOM,RNGFX

continue_volley:
    move.w P_ADD,d6
    beq continue_release
    move.l RNGFX,d0
    subq.w #1,d6

add_rocket:
    jsr generate
    dbra d6,add_rocket
    move.l d0,RNGFX

continue_release:
    move.w P_ALL_OF_CONTINUE,P_ADD
    move.w P_AFTER,P_ALL_OF_CONTINUE
    clr.w P_AFTER
    lea P_STACK,a0
    move.w P_OCCUPIED,d0
    adda.w d0,a0
    lea P_DURATION,a1
    moveq #0,d1

release_particle:
    tst.b (a1)
    beq advance_particle
    subq.b #1,(a1)
    bne advance_particle
    move.b d1,-(a0)
    subq.w #1,d0

advance_particle:
    addq.w #1,a1
    addq.w #1,d1
    cmpi.w #106,d1
    bcs release_particle
    move.w d0,P_OCCUPIED

cycle_done:
    rts

durations_flight:
    dc.w 44,4608,45,4608,45,4608,45,100,46,4608,46,2926,47,4608,47,4608,47,524,48,4608,48,4608,48,745,49,4608,49,4608,49,3414,50,4608,50,4608,50,4608,50,2761,51,4608
