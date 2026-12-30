; Work RAM, cartridge header, interrupt handlers, game loop, piece motion and scoring.

MG_TICK = $100070
MG_SEED = $100072
MG_FIRST = $100074
MG_CONTINUE = $100076
MG_WAITING = $100078
MG_WINS = $10007a
MG_LOSER = $10007c
MG_TIE = $10007e
MG_FIRE = $100080
MG_SHOT = $100098
MG_VOLLEY = $10009a
MG_BUTTON = $10009c
MG_RESUME = $10009e
MG_SHOWN = $1000a0
MG_AGE = $1000a2
SO_COIN = $1000a4
MG_JOIN = $1000a6
MG_CODE = $64fa0
MG_BEFORE = MG_CODE
MG_END = MG_CODE+4
MG_INVITE = MG_CODE+8
MG_SEND = MG_CODE+12
MG_VOLLEYS = MG_CODE+16
MG_LUT = $10a700+16*200
SPIN_PHASE = $d100
READY_MAP = $8800
RELIEF_INDEX = $42640
RELIEF_END = $9400
MG_FRAME = $2fea00
MG_COUNT = MG_FRAME
MG_RESULT = MG_FRAME+4
MG_NUMBER = MG_FRAME+8
MG_TRANSITION = MG_FRAME+12
VIEW_ICON = $62000
LINES_OCCUPIED = $62020
LINES_LINEAR = $62028
LINES_PROJ = $56430
COPY_PROJ = LINES_PROJ+4
RANKS_XRAY = $45000
SHADES_SHARDS = $46c00
AUDIO = $2ff100
SO_TURN = AUDIO
SO_BEGIN = AUDIO+4
SO_NEXT = AUDIO+8
SO_CLEARED = AUDIO+12
SO_BRAVO = AUDIO+16
SO_ALERT = AUDIO+20
SO_ITEM = AUDIO+24
SO_PHASE = AUDIO+28
SO_PARTICLES = AUDIO+32
SO_COMPACTION = AUDIO+36
SO_PORT = $320000
P_OVERRUN = $10994a
P_TONE = P_OVERRUN+2
FIRE_SOLO = $2dd100
POSES_SOLO = FIRE_SOLO+128+27*192*2
SO_INDEX = $1001b8
SO_CREDIT = $1001ba
SO_MUSIC = $1001bb
SO_TOP = $1001bc
SO_CONTINUE = $1001be
SO_RANDOM = $1001c0
SO_LATE = $1001c4
SO_CLICK = $1001c6
AGE_GRADE = $1001d0
PAUSE_S9 = $1001fe
CODE_GRADE = $2dc000
DATES_GRADE = $2dc380
TONES_GRADE = $2dc400
AURAS = $a8bd
POSE_REFLECTION = $1001d2
TILES_REFLECTION = $1001d4
BACKDROP_ACTIVE = $1001d6
NEW_BACKGROUND = $47000
PALETTES_BACKGROUNDS = $47400
END_AGE = $1001d8
END_CONDITIONS = $1001da
END_GM = $1001dc
END_COUNTDOWN = $1001de
END_SERIES = $1001e0
END_STATE = $1001e2
END_TIME = $1001e4
END_MENU = $1001e8
END_INITIALS = $1001ea
END_BUTTONS = $1001ee
SIGNATURE_RANK = $100008
LAST_RANK = $100002
LAST_DAY = $100052
SUM_RANK = $10000c
RECORDS = $100010
SESSION_RANK = $10004c
END_ROCKETS = $100060
END_SHARD = $100064
END_DRAW = $100068
END_AFTER = $10006c
END_ACTIVE = $10006e
END_COLORS = $1000a8
END_GRADE = $85c
END_THRESHOLD = END_GRADE+12
END_PATIENCE = END_THRESHOLD+18
END_TONES = $58400
CODE_END = $55800
END_PASSAGE = CODE_END
END_TURN = CODE_END+4
END_DRAWING = CODE_END+8
END_EFFECT = CODE_END+12
END_CLEAN = CODE_END+16
REFLECTIONS_STRIDE = $68000
REFLECTIONS_INKS = REFLECTIONS_STRIDE+2
REFLECTIONS_BACKGROUND = $56500
REFLECTIONS_INDICES = $2dd200
REFLECTIONS_CONTINUE = $2e0e00
REFLECTIONS_END = $60c00
REFLECTIONS_XY = $61600
REFLECTIONS_OR = $61b00
REFLECTIONS_TILES = $b87c
WATCH = $300001
JOY1 = $300000
JOY2 = $340000
START = $380000
ADDR = $3c0000
DATA = $3c0002
INC = $3c0004
ACK = $3c000c
FRAME = $100100
LATE = $100104
BUSY = $100108
PLAYERS = $10010a
TWENTY = $10010c
MENU = $10010d
COUNTIN = $10010e
NOW = $100110
PREV = $100114
EDGE = $100118
FRAC = $10011c
SECONDS = $10011e
MINUTES = $100120
FINISH = $100122
RESTART = $100124
SESSION = $100126
CABINET = $100128
REGISTERED = $100129
INPUT = $10012b
ORIGIN_INVITE = $10012c
BIOS_MODE = $10fd80
REQUEST_local = $10fdae
STATE_BIOS = $10fdaf
DEBIT = $10fdb0
REQUEST = $10fdb4
IN_GAME = $10fdb6
CREDITS = $d00034
SIGN = $10017c
TURN = $100180
WITH_PIECE = $100182
TITLE_VISIBLE = $100184
BRAVO_OR = $100b4b
BURST_A = $35080
BURST_B = $32b00
BURST_C = $45600
BURST_CENTER = $d700
BRAVO1 = $1001b0
BRAVO2 = BRAVO1+2
COUNT_BRAVO = BRAVO2+2
J1 = $100200
J2 = $100600
PH = 0
PI = 2
XX = 4
YY = 6
RT = 8
NX = 10
LD = 12
NUM = 14
WAIT = 16
LV = 18
LINES = 20
PTS = 22
FRACT = 26
DAS = 28
KEY = 30
NEW = 31
DIR = 32
COUNT = 34
SEQ = 36
DROP = 40
RESUME_CUBES = 42
CHECK = 44
GHOST = 46
STREAK = 48
ROW = 128
GAUGE = 58
PENDING = 60
ACTIVE = 62
USED = 64
MARK = 66
NEXTMARK = 68
BAG = 70
BAGCOUNT = 74
CHARGE = 76
RESERVED = 78
STUN = 80
SPECIAL = 82
DURATION = 84
WAITING = 86
TARGET = 88
FXDATA = 90
FXHEIGHT = 92
FOE = 94
STAGED = 98
FULL = 100
ANIM = 102
DEFER = 104
HITS = 106
ROLL = 108
MORPH = 110
TONE_PIECE = 50
TONE_NEXT = 1020
TONE_SHADOW = 1022
VIEW = 112
QUEUE = 992
GGREEN_A = QUEUE+16
GGREEN_B = GGREEN_A+2
GDIR = GGREEN_B+2
GFLASH = GDIR+2
GDISPLAY = GFLASH+2
FLASH = 114
CONSTR = 116
CRUSHED = 118
DELAY = 120
SKIP = 122
BANNER = 124
END_NEGA = 126
GARBAGE = 832
ELAPSED = $100144
BACKDROP = 21
TIMER = BACKDROP+COUNT_BACKDROP
BLOCKS1 = TIMER+8
BLOCKS2 = BLOCKS1+25
FRAME1 = BLOCKS2+25
BAR1 = FRAME1+COUNT_GAUGES
PROJ1 = BAR1+8
PROJ2 = PROJ1+112
SIGNAL_SOLO = PROJ2
SIGNAL_REMAINING = $1000ac
TONE_DUEL = 245
TONE_DEFEAT = 253
TONE_WINS = 254
MG_LAST = $1000ae
MG_PAIRS = $1000b0
SIGNAL_READY = $2ff580
SIGNAL_GO = $2ffc00
RNGFX = $100160
REMAINING1 = $100164
REMAINING2 = $100166
RELEASED = $100168
ORIGIN1 = $100170
ORIGIN2 = $100172
LIGHT = $100174
TONES = $105000
SHARDS1 = $104000
SHARDS2 = $104400
BEFORE = $102000
TEMP = $102400
    dc.l $10f300,$c00402,$c00408,$c0040e,$c00414
    org $64
    dc.l vblank,irq2,irq3
    org $100
    dc.b $4e,$45,$4f,$2d,$47,$45,$4f,$00
    dc.w $9995
    dc.l $100000,OP_SAVE
    dc.w OP_SIZE
    dc.b 0,1
    dc.l OPTIONS,OPTIONS,OPTIONS
    jmp begin
    jmp entry
    jmp transition_slot
    jmp do_return
    org $182
    dc.l RECO
    org $400

begin:
    move.w #$2700,sr
    move.l #$10f300,a7
    move.b #0,WATCH
    jsr service_initial
    move.b #0,$3a0013
    move.b #0,$3a001b
    move.b #0,$3a001f
    move.b #0,$3a0001
    move.w #0,$3c0006
    move.w #7,ACK
    moveq #0,d6
    cmpi.l #$54474d31,SIGN
    bne input_title
    cmpi.b #3,REQUEST_local
    bne input_title
    move.b TWENTY,d6

input_title:
    lea FRAME,a0
    moveq #63,d7

clear:
    clr.l (a0)+
    dbra d7,clear
    clr.l MG_FIRST
    clr.l MG_WAITING
    clr.l MG_RESUME
    clr.w MG_AGE
    clr.w SO_COIN
    clr.w MG_JOIN
    clr.l MG_TICK
    clr.l RNGFX
    move.b d6,TWENTY
    cmpi.l #$54455354,$10f200
    beq machine_ready
    move.b #1,CABINET
    move.b JOY1,NOW
    move.b JOY2,NOW+1
    not.w NOW

machine_ready:
    jsr op_init
    lea BASEPAL,a0
    lea $400000,a1
    move.w #255,d7

palbase:
    move.w (a0)+,(a1)+
    dbra d7,palbase
    move.w #0,$401ffe
    move.l #$54474d31,SIGN
    bsr load
    move.w #7,ACK
; @timing fixed

loop:
    stop #$2000
    move.b #1,BUSY
    move.l NOW,PREV
    move.b JOY1,NOW
    move.b JOY2,NOW+1
    move.b START,NOW+2
    not.l NOW
    move.l PREV,d0
    not.l d0
    and.l NOW,d0
    move.l d0,EDGE
    tst.b CABINET
    beq panel_lab
    tst.b $10fd82
    bne loop_arcade
    jmp aes_tick

; The BIOS has already accepted the start. Distinguish a join from a fresh game.
loop_arcade:
    jsr launch_right
    tst.b INPUT
    beq none_begin
    clr.b INPUT
    clr.w MG_JOIN
    tst.b PLAYERS
    beq first_paid
    jsr op_before_join
    move.w #1,MG_JOIN
    bra inviting_known

first_paid:
    moveq #1,d0
    cmpi.b #2,REGISTERED
    bne first_known
    moveq #2,d0

first_known:
    move.w d0,MG_FIRST

inviting_known:
    move.b #1,PLAYERS
    cmpi.b #3,REGISTERED
    bne begin_accepted
    move.b #2,PLAYERS

begin_accepted:
    bsr preparation
    bra next_local

none_begin:
    tst.b PLAYERS
    bne game_cabinet
    jsr op_input
    bra next_local

game_cabinet:
    tst.b FINISH
    bne gameover
    bra none_input

panel_lab:
    tst.b PLAYERS
    bne game
    jsr op_input
    bra next_local

game:
    tst.b FINISH
    bne gameover
    cmpi.b #1,PLAYERS
    bne none_input
    tst.w END_AGE
    bne none_input
    btst #2,EDGE+2
    beq none_input
    move.b #2,PLAYERS
    bsr preparation
    bra next_local

none_input:
    btst #7,NOW
    beq do_continue
    btst #0,EDGE+2
    bne quit

do_continue:
    tst.b CFG_TRAIN
    beq continue_countdown
    jmp op_begin_training

continue_countdown:
    tst.w COUNTIN
    beq games
    subq.w #1,COUNTIN
    beq clear_ready
    move.w COUNTIN,d0
    subq.w #1,d0
    cmpi.w #77,d0
    bcc ready_rain
    mulu #200,d0
    lea $10a700,a0
    adda.w d0,a0
    moveq #49,d0

cleared_rain:
    clr.l (a0)+
    dbra d0,cleared_rain

ready_rain:
    jsr MG_BEFORE
    bra next_local

clear_ready:
    clr.w MG_RESUME
    cmpi.b #1,PLAYERS
    bne release_fix
    move.w #3,SIGNAL_REMAINING

release_fix:
    move.w #$700f,ADDR
    moveq #39,d0
    moveq #0,d1

end_ready:
    move.w d1,DATA
    dbra d0,end_ready

games:
    tst.w PAUSE_S9
    bne next_local
    addq.l #1,OP_TIME
    tst.w SIGNAL_REMAINING
    beq without_signal
    subq.w #1,SIGNAL_REMAINING
    move.w SIGNAL_REMAINING,d0
    jsr signal_solo

without_signal:
    lea $101000,a6
    btst #0,FRAME+3
    beq buffer_ok
    lea $101800,a6

buffer_ok:
    tst.l END_ROCKETS
    beq buffer_fixed
    jsr END_EFFECT

buffer_fixed:
    tst.w $106402
    bne grains_visible
    tst.w $10640a
    beq without_grains

grains_visible:
    move.w #4,$2ffff0
    jsr CODE_RAIN+6
    move.w #0,$2ffff0

without_grains:
    cmpi.w #13,VIEW(a6)
    beq spiral_next
    cmpi.w #13,1024+VIEW(a6)
    bne halo_next

spiral_next:
    move.w #6,$2ffff0
    jsr CODE_CHARGES+36
    move.w #0,$2ffff0
    bra continue_grains

halo_next:
    cmpi.w #1,VIEW(a6)
    beq light_next
    cmpi.w #1,1024+VIEW(a6)
    bne continue_grains

light_next:
    move.w #6,$2ffff0
    jsr CODE_CHARGES+12
    move.w #0,$2ffff0

continue_grains:
    bsr ribbons_exchange
    bsr movement_fields
    bsr movement_fall
    bsr display
    bsr glow_item
    bsr frames_versus
    bsr particles
    tst.l BRAVO1
    beq without_bravo
    jsr ANIM_BRAVO

without_bravo:
    bsr stopwatch
    tst.w END_AGE
    beq without_credits
    jsr END_DRAWING

without_credits:
    move.l RNGFX,d0
    bsr generate
    move.l d0,RNGFX
    addq.w #1,MG_TICK
    move.l d0,d4
    swap d4
    andi.w #32767,d4
    addq.w #1,d4
    add.w MG_SEED,d4
    move.w d4,MG_SEED

without_tick_round:
    cmpi.w #11,J1+VIEW
    beq animate_morph
    cmpi.w #11,J2+VIEW
    beq animate_morph
    cmpi.w #14,J1+VIEW
    beq animate_morph
    cmpi.w #14,J2+VIEW
    bne play_left

animate_morph:
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS
    move.w #0,$2ffff0
; @timing relax

play_left:
    lea J1,a5
    cmpi.b #2,REGISTERED
    beq commands_right
    move.b NOW,KEY(a5)
    move.b EDGE,NEW(a5)
    bra stride_solo

commands_right:
    move.b NOW+1,KEY(a5)
    move.b EDGE+1,NEW(a5)

stride_solo:
    tst.w END_AGE
    beq game_ordinary
    jsr END_TURN
    tst.w d0
    bne quit
    bra show

game_ordinary:
    tst.w OP_DOUBLE
    beq player_present
    cmpi.w #110,PH(a5)
    bcc log_second

player_present:
    bsr logic
    cmpi.b #2,PLAYERS
    bne show

log_second:
    lea J2,a5
    move.b NOW+1,KEY(a5)
    move.b EDGE+1,NEW(a5)
    tst.w OP_DOUBLE
    bne game_parallel
    bsr logic
    bsr effects
    jsr op_match
    bra show

game_parallel:
    cmpi.w #110,PH(a5)
    bcc solo_done
    bsr logic

solo_done:
    jsr op_practice_display
    jsr op_double_check
    beq quit

show:
    cmpi.b #2,PLAYERS
    beq continue_particles
    jsr SO_PARTICLES

continue_particles:
    bsr random_scene
    bsr archive
    cmpi.w #11,J1+VIEW
    beq prepare_rain
    cmpi.w #11,J2+VIEW
    beq prepare_rain
    cmpi.w #14,J1+VIEW
    beq prepare_rain
    cmpi.w #14,J2+VIEW
    beq prepare_rain
    cmpi.w #6,J1+END_NEGA
    bne end_metal_right
    cmpi.w #$220,J1+RESERVED
    beq prepare_rain

end_metal_right:
    cmpi.w #6,J2+END_NEGA
    bne continue_time
    cmpi.w #$220,J2+RESERVED
    bne continue_time

prepare_rain:
    move.w #5,$2ffff0
    jsr CODE_MUTATIONS+42
    tst.w d0
    beq lighting_rain
    cmpi.w #3,d0
    bne copy_faces
    move.w #6,$2ffff0
    jsr CODE_CHARGES+18
    bra lighting_rain

copy_faces:
    move.w d0,$2ffff0
    jsr CODE_FACES

lighting_rain:
    move.w #4,$2ffff0
    jsr CODE_RAIN
    move.w #0,$2ffff0

continue_time:
    cmpi.w #1,J1+VIEW
    beq palette_reserve
    cmpi.w #1,J2+VIEW
    beq palette_reserve
    cmpi.w #13,J1+VIEW
    beq palette_reserve
    cmpi.w #13,J2+VIEW
    bne count_time

palette_reserve:
    move.w #6,$2ffff0
    jsr CODE_CHARGES+42
    move.w #0,$2ffff0

count_time:
    tst.w END_AGE
    bne next_local
    bsr time
    tst.b FINISH
    beq next_local
    tst.l BRAVO1
    beq end_without_bravo
    jsr ANIM_BRAVO

end_without_bravo:
    cmpi.b #2,PLAYERS
    beq continue_duel
    bsr time
    move.w #1,END_AGE
    bra next_local

continue_duel:
    clr.w SESSION
    move.w #108,RESTART
    jsr verdict_send
    bra next_local

gameover:
    cmpi.b #1,PLAYERS
    beq games
    tst.b CABINET
    bne round_in_progress
    tst.w RESTART
    bne round_in_progress

wait_return:
    move.b EDGE+2,d0
    andi.b #5,d0
    bne quit

round_in_progress:
    jsr verdict_moving
    cmpi.w #200,SESSION
    bcc again

drawn_end:
    cmpi.b #2,FINISH
    beq end_on_fade
    lea J1,a5
    bsr gray
    lea J2,a5
    bsr gray
    lea $101000,a6
    bsr archive
    bsr particles
    bsr display_verdict
    bsr glow_item
    bsr frames_versus
    cmpi.w #1,SESSION
    bhi again
    bsr stopwatch
    bsr time

again:
    jsr op_resolve
    tst.w RESTART
    beq next_local
    subq.w #1,RESTART
    bra next_local

quit:
    tst.w END_ACTIVE
    beq halt_sound
    jsr END_CLEAN

halt_sound:
    moveq #4,d0
    bsr sound
    tst.b CABINET
    beq quit_lab
    tst.b $10fd82
    bne quit_cabinet
    jmp aes_end

quit_cabinet:
    jmp return_bios

quit_lab:
    clr.b PLAYERS
    clr.b FINISH
    clr.w END_AGE
    clr.b MENU
    bsr load

next_local:
    tst.b OP_MENU
    bne op_without_sound
    jsr SO_TURN
    jsr branding

op_without_sound:
    clr.b BUSY
    bra loop

; Wait for the sound CPU response before issuing another command.
sound:
    move.l d1,-(a7)
    move.l d2,-(a7)
    move.b SO_PORT,d1
    move.b d0,SO_PORT
    moveq #31,d2

sound_reply:
    cmp.b SO_PORT,d1
    bne sound_ok
    dbra d2,sound_reply
    addq.w #1,SO_LATE

sound_ok:
    move.l (a7)+,d2
    move.l (a7)+,d1
    rts

; A busy flag here means the previous update crossed the frame boundary.
vblank:
    tst.b BIOS_MODE
    bpl leave_bios
    move.w #4,ACK
    move.b #0,WATCH
    addq.l #1,FRAME
    tst.b BUSY
    beq ok
    addq.l #1,LATE

ok:
    tst.b CABINET
    beq resume_vbl
    dc.w $48e7,$fffe
    jsr $c0044a
    dc.w $4cdf,$7fff

resume_vbl:
    rte

leave_bios:
    jmp $c00438

irq2:
    move.w #2,ACK
    rte

irq3:
    move.w #1,ACK
    rte

do_return:
    rts

menu:
    move.b EDGE,d0
    or.b EDGE+1,d0
    btst #7,d0
    beq code
    jsr op_switch_speed
    clr.b MENU
    bra choice

code:
    tst.b d0
    beq choice
    lea CODEG,a0
    moveq #0,d1
    move.b MENU,d1
    adda.w d1,a0
    cmp.b (a0),d0
    bne error
    addq.b #1,MENU
    cmpi.b #11,MENU
    bne choice
    move.b #1,TWENTY

error:
    clr.b MENU

choice:
    tst.b CABINET
    beq title_lab
    jmp ANIMATION

title_lab:
    jsr shown_menu
    move.b EDGE+2,d0
    andi.b #5,d0
    beq do_return
    move.b #1,PLAYERS
    btst #2,d0
    beq preparation
    move.b #2,PLAYERS

preparation:
    clr.l END_AGE
    clr.l END_GM
    clr.l END_SERIES
    clr.l END_TIME
    clr.l END_MENU
    clr.l END_INITIALS+2
    clr.l END_ROCKETS
    clr.l END_SHARD
    clr.l END_COLORS
    clr.w SIGNAL_REMAINING
    clr.l END_AFTER
    clr.w BACKDROP_ACTIVE
    clr.l BRAVO1
    clr.b BRAVO_OR
    tst.w COUNT_BRAVO
    beq first_well
    clr.w COUNT_BRAVO
    lea MOVING_PAL,a0
    lea $400000+157*32,a1
    moveq #7,d0

render_badge:
    move.l (a0)+,(a1)+
    dbra d0,render_badge

first_well:
    clr.l FRAC
    clr.w MINUTES
    move.b #1,$10012a
    move.w #125,COUNTIN
    tst.b CABINET
    beq delay_measure
    move.w #169,COUNTIN
    cmpi.b #2,PLAYERS
    bne delay_measure
    move.w #221,COUNTIN
    cmpi.w #2,MG_FIRST
    bne delay_measure
    subq.w #1,COUNTIN

delay_measure:
    tst.w MG_RESUME
    beq new_place
    move.w #169,COUNTIN
    bra start_sound

new_place:
    clr.w MG_WAITING
    clr.w MG_CONTINUE
    clr.w MG_SHOWN
    clr.w MG_AGE
    tst.b CABINET
    beq clock_local
    cmpi.b #2,PLAYERS
    bne clock_local
    tst.l $10013c
    bne clock_local
    move.w #1,MG_AGE
    cmpi.w #20,J1+PH
    bne begin_of_challenge
    move.w #3,MG_AGE

begin_of_challenge:
    tst.l RNGFX
    bne start_sound
    move.l FRAME,d0
    mulu #3797,d0
    addi.l #$40324479,d0
    move.l d0,RNGFX

clock_local:
    move.w FRAME+2,MG_TICK
    move.w FRAME+2,MG_SEED

start_sound:
    jsr SO_BEGIN
    move.l $10013c,d7
    bne seed_ok
    move.l FRAME,d7
    mulu #3797,d7
    addi.l #$40324479,d7

choice_launch:
    move.l d7,d0
    bsr generate
    move.l d0,d7
    bsr index
    cmpi.w #3,d0
    beq choice_launch
    cmpi.w #4,d0
    beq choice_launch
    cmpi.w #7,d0
    beq choice_launch

seed_ok:
    move.l d7,a3
    clr.l $10013c
    lea J1,a5
    bsr initial
    lea J2,a5
    bsr initial
    move.l #J2,J1+FOE
    move.l #J1,J2+FOE
    jsr op_start
    tst.w MG_AGE
    beq random_local
    bsr first_draw_duel
    bra random_in_place

random_local:
    move.l a3,RNGFX

random_in_place:
    move.l RNGFX,SO_RANDOM
    clr.l REMAINING1
    clr.l RELEASED
    bsr initialize_radius
    clr.l HALF_ACTIVE
    clr.l OPTICAL1
    clr.l OPTICAL2
    clr.w BROKEN1
    clr.w BROKEN2
    clr.l ELAPSED
    clr.l $106400
    clr.w $10640a
    clr.l $10e400
    lea $101000,a6
    bsr archive
    lea $101800,a6
    bsr archive
    tst.w MG_RESUME
    bne do_return
    tst.w MG_AGE
    beq new_plan
    tst.w MG_JOIN
    bne do_return

new_plan:
    bra load

initial:
    move.l a5,a0
    move.w #255,d7

empty:
    clr.l (a0)+
    dbra d7,empty
    move.w #1,GGREEN_A(a5)
    move.w #1,GDIR(a5)
    lea WALLS,a0
    lea ROW(a5),a1
    move.w #175,d7

walls:
    move.l (a0)+,(a1)+
    dbra d7,walls
    move.w #10,PH(a5)
    move.w #1,STREAK(a5)
    move.l #$fffff,BAG(a5)
    move.l a3,d0
    bsr index
    move.w d0,NX(a5)
    move.b d0,52(a5)
    move.b #3,53(a5)
    move.b #3,54(a5)
    move.b #3,55(a5)
    move.l a3,SEQ(a5)
    rts

; A5 points to the player being updated. Each well has its own timers.
logic:
    tst.w SKIP(a5)
    beq no_stride_breakup
    clr.w SKIP(a5)
    cmpi.w #20,PH(a5)
    bne no_stride_breakup
    bsr scatter_piece
    moveq #18,d0
    bsr sound
    move.w #100,PH(a5)
    rts

no_stride_breakup:
    tst.w STUN(a5)
    bne do_return
    cmpi.w #10,PH(a5)
    beq birth
    move.b KEY(a5),d0
    andi.b #12,d0
    move.w DIR(a5),d1
    clr.w DIR(a5)
    tst.b d0
    beq neutral
    cmpi.b #12,d0
    beq neutral
    move.b d0,DIR+1(a5)
    cmp.b d1,d0
    bne dasstart
    move.w DAS(a5),d1
    cmp.w OP_DAS,d1
    bcc stage
    addq.w #1,DAS(a5)
    bra stage

dasstart:
    clr.w DAS(a5)
    bra stage

neutral:
    clr.w DAS(a5)

stage:
    move.w PH(a5),d0
    cmpi.w #20,d0
    beq active_local
    cmpi.w #10,d0
    beq birth
    cmpi.w #70,d0
    beq do_raise
    cmpi.w #80,d0
    beq delay_line
    cmpi.w #81,d0
    beq delay_final
    cmpi.w #100,d0
    bne patience
    move.w #10,PH(a5)
    rts

patience:
    cmpi.w #50,d0
    beq compact
    subq.w #1,WAIT(a5)
    beq waiting_ended
    cmpi.w #30,d0
    bne waiting_bravo
    cmpi.w #1,WAIT(a5)
    bne do_return
    moveq #16,d0
    bra sound

waiting_bravo:
    cmpi.w #40,d0
    bne do_return
    tst.w FULL(a5)
    beq do_return
    cmpi.w #39,WAIT(a5)
    bne do_return
    jmp SO_BRAVO

waiting_ended:
    cmpi.w #30,d0
    beq anchor
    cmpi.w #40,d0
    bne next_level
    move.w #50,PH(a5)
    rts

next_level:
    move.w #100,PH(a5)
    jsr SO_ALERT
    moveq #0,d0
    move.w LV(a5),d0
    cmpi.w #998,d0
    bcc do_return
    divu #100,d0
    swap d0
    cmpi.w #99,d0
    beq do_return
    addq.w #1,LV(a5)
    jmp op_level_limit

birth:
    tst.w PENDING(a5)
    beq without_attack
    move.w #70,PH(a5)
    rts

without_attack:
    move.w #20,PH(a5)
    move.w NX(a5),PI(a5)
    addq.w #1,NUM(a5)
    bsr draw_local
    cmpi.b #2,PLAYERS
    bne birth_solo
    tst.w OP_DOUBLE
    bne birth_solo
    bsr load_gauge

birth_solo:
    tst.b CFG_BIG
    beq op_regular_piece
    jsr op_giant

op_regular_piece:
    move.w #4,XX(a5)
    move.w #21,YY(a5)
    clr.w FRACT(a5)
    move.w OP_LOCK,LD(a5)
    clr.w DROP(a5)
    clr.w RT(a5)
    bsr position
    move.b KEY(a5),d3
    andi.b #$70,d3
    beq create
    moveq #1,d2
    btst #5,d3
    beq irs
    moveq #3,d2

; Sample the held rotation input before the initial fall.
irs:
    bsr collision
    bne create
    move.w d2,RT(a5)
    moveq #20,d0
    bsr sound

create:
    bsr position
    bsr collision
    bne failure
    tst.b TWENTY
    bne fall_initial
    move.w OP_GRAV,d7
    bne birth_step
    cmpi.w #251,LV(a5)
    bcs piece_ready
    cmpi.w #500,LV(a5)
    bcc fall_initial
    move.w LV(a5),d4
    add.w d4,d4
    lea GRAV,a0
    move.w (a0,d4.w),d7
    lsr.w #8,d7
    beq piece_ready

birth_step:
    subq.w #1,d1
    bsr collision
    bne piece_ready
    move.w d1,YY(a5)
    subq.w #1,d7
    bne birth_step
    bra piece_ready

fall_initial:
    bsr floor
    move.w d1,YY(a5)

piece_ready:
    jmp SO_NEXT

failure:
    move.w #110,PH(a5)
    clr.w WAIT(a5)
    clr.w COUNT(a5)
    move.b #1,FINISH
    cmpi.w #7,FXDATA(a5)
    bne do_return
    tst.w END_NEGA(a5)
    beq do_return
    move.b #2,FINISH
    rts

active_local:
    bsr position
    move.b NEW(a5),d3
    tst.w ROLL(a5)
    beq choice_rotation
    clr.w ROLL(a5)
    moveq #16,d3

choice_rotation:
    andi.b #$70,d3
    beq translation
    btst #5,d3
    beq anti
    subq.w #1,d2
    bra angle

anti:
    addq.w #1,d2

angle:
    andi.w #3,d2
    bsr trial_angle
    bne rejected
    move.w d0,XX(a5)
    cmpi.w #$240,SPECIAL(a5)
    bne valid
    move.w d2,d6
    move.w PI(a5),d7
    move.w MORPH(a5),PI(a5)
    move.w RT(a5),d2
    bsr trial_angle
    beq morph_allowed
    move.w d7,PI(a5)
    move.w XX(a5),d0

morph_allowed:
    move.w d0,XX(a5)
    move.w d6,d2
    bsr trial_angle
    bne rejected

valid:
    move.w d2,RT(a5)
    move.w d0,XX(a5)
    bra rejected

trial_angle:
    bsr collision
    tst.w d3
    beq do_return
    cmpi.w #2,PI(a5)
    beq stop_angle
    cmpi.w #5,PI(a5)
    bcs right
    cmpi.w #7,PI(a5)
    beq stop_angle
    cmpi.w #$250,SPECIAL(a5)
    beq stop_double
    andi.w #31,d4
    cmpi.w #2,d4
    beq stop_angle

right:
    cmpi.w #$250,SPECIAL(a5)
    beq giant_right
    addq.w #1,d0
    bsr collision
    tst.w d3
    beq do_return
    subq.w #2,d0
    bsr collision

stop_angle:
    tst.w d3
    rts

stop_double:
    andi.w #28,d4
    beq stop_angle

giant_right:
    addq.w #2,d0
    bsr collision
    tst.w d3
    beq do_return
    subq.w #4,d0
    bsr collision
    bra stop_angle

rejected:
    bsr position

translation:
    tst.w DIR(a5)
    beq gravity_local
    jsr op_arr
    bne gravity_local

move:
    addq.w #1,d0
    cmpi.w #4,DIR(a5)
    bne attempt
    subq.w #2,d0

attempt:
    bsr collision
    tst.w d3
    bne gravity_local
    move.w d0,XX(a5)

; Resolve the fall separately from the lock timer.
gravity_local:
    bsr position
    moveq #20,d7
    tst.b TWENTY
    beq speed
    tst.w DIR(a5)
    bne drop
    btst #1,KEY(a5)
    beq drop
    addq.w #1,DROP(a5)
    bra drop

speed:
    move.w OP_GRAV,d7
    beq speed_game
    lsl.w #8,d7
    bra speed_selected

speed_game:
    lea GRAV,a0
    move.w LV(a5),d4
    lsl.w #1,d4
    adda.w d4,a0
    move.w (a0),d7

speed_selected:
    tst.w DIR(a5)
    bne fraction
    btst #1,KEY(a5)
    beq fraction
    addq.w #1,DROP(a5)
    cmpi.w #256,d7
    bcc fraction
    move.w #256,d7

fraction:
    add.w FRACT(a5),d7
    move.w d7,FRACT(a5)
    andi.w #255,FRACT(a5)
    lsr.w #8,d7

drop:
    tst.w d7
    beq under_piece

step:
    subq.w #1,d1
    bsr collision
    tst.w d3
    bne on_floor
    move.w d1,YY(a5)
    move.w OP_LOCK,LD(a5)
    subq.w #1,d7
    bne step

under_piece:
    subq.w #1,d1
    bsr collision
    tst.w d3
    beq do_return

on_floor:
    move.w LD(a5),d3
    cmp.w OP_LOCK,d3
    bne floor_without_noise
    moveq #17,d0
    bsr sound

floor_without_noise:
    clr.w FRACT(a5)
    tst.w DIR(a5)
    bne delay_floor
    btst #1,KEY(a5)
    bne lock

delay_floor:
    subq.w #1,LD(a5)
    bne do_return

lock:
    clr.w LD(a5)
    move.w #30,PH(a5)
    move.w #4,WAIT(a5)
    rts

position:
    move.w XX(a5),d0
    move.w YY(a5),d1
    move.w RT(a5),d2
    rts

address:
    lea ROW(a5),a0
    move.w d1,d3
    lsl.w #4,d3
    add.w d0,d3
    add.w d3,d3
    adda.w d3,a0
    move.w PI(a5),d3
    lsl.w #2,d3
    add.w d2,d3
    lsl.w #3,d3
    cmpi.w #$250,SPECIAL(a5)
    bne shape_normal
    lea GIANT,a1
    lsl.w #2,d3
    adda.w d3,a1
    moveq #15,d5
    rts

shape_normal:
    lea POSES,a1
    adda.w d3,a1
    moveq #3,d5
    rts

collision:
    bsr address
    cmpi.w #15,d5
    bne in_grid
    cmpi.w #8,d1
    bcs watch
    cmpi.w #21,d1
    bcc watch

in_grid:
    move.w (a1)+,d4
    move.w (a0,d4.w),d3
    bne output
    dbra d5,in_grid
    rts

watch:
    move.w (a1)+,d4
    move.w a0,d3
    sub.w a5,d3
    add.w d4,d3
    cmpi.w #832,d3
    bcc cell_next
    cmpi.w #160,d3
    bcs giant_stop
    andi.w #31,d3
    beq giant_stop
    cmpi.w #22,d3
    bcc giant_stop

cell_ordinary:
    move.w (a0,d4.w),d3
    bne output

cell_next:
    dbra d5,watch
    moveq #0,d3
    rts

giant_stop:
    moveq #1,d3

output:
    rts

floor:
    bsr address
    move.w d0,-(a7)
    move.w d2,-(a7)
    cmpi.w #15,d5
    beq floor_giant
    move.w (a1)+,d0
    move.w (a1)+,d2
    move.w (a1)+,d4
    move.w (a1),d5

descent_vertical:
    adda.w #-32,a0
    subq.w #1,d1
    move.w (a0,d0.w),d3
    bne descent_end
    or.w (a0,d2.w),d3
    or.w (a0,d4.w),d3
    or.w (a0,d5.w),d3
    beq descent_vertical

descent_end:
    addq.w #1,d1
    move.w (a7)+,d2
    move.w (a7)+,d0
    rts

floor_giant:
    move.w 2(a1),d0
    move.w 10(a1),d2
    move.w 18(a1),d4
    move.w 26(a1),d5

descent_giant:
    adda.w #-32,a0
    subq.w #1,d1
    move.l (a0,d0.w),d3
    or.l (a0,d2.w),d3
    or.l (a0,d4.w),d3
    or.l (a0,d5.w),d3
    beq descent_giant
    bra descent_end

paint:
    bsr address

write:
    move.l a0,a2
    adda.w (a1)+,a2
    cmpi.w #$250,SPECIAL(a5)
    bne cell_visible
    move.l a2,d3
    sub.l a5,d3
    cmpi.w #832,d3
    bcc cell_high
    cmpi.w #256,d6
    bcc cell_visible
    move.w d5,d3
    andi.w #3,d3
    or.w d6,d3
    move.w d3,(a2)
    bra cell_high

cell_visible:
    move.w d6,(a2)

cell_high:
    dbra d5,write
    rts

tint:
    move.w PI(a5),d6
    ror.w #4,d6
    or.w PI(a5),d6
    tst.w MARK(a5)
    beq without_mark
    move.w MARK(a5),d5
    lsl.w #4,d5
    ori.w #1024,d5
    or.w d5,d6
    rts

without_mark:
    or.w SPECIAL(a5),d6
    rts

anchor:
    clr.w USED(a5)
    clr.w STAGED(a5)
    clr.w FULL(a5)
    cmpi.b #2,PLAYERS
    bne pose_simple
    bsr capture

pose_simple:
    bsr position
    bsr tint
    bsr lock_local
    clr.w COUNT(a5)
    lea ROW+32(a5),a0
    moveq #19,d7

scan:
    lea 2(a0),a1
    moveq #9,d6

chain:
    tst.w (a1)+
    beq continue_scan
    dbra d6,chain
    cmpi.b #2,PLAYERS
    bne clear_line
    tst.w OP_DOUBLE
    bne clear_line
    bsr inspect_line
    tst.w d0
    bne continue_scan

clear_line:
    bsr save_cubes
    addq.w #1,COUNT(a5)
    move.w #$fffe,(a0)
    lea 2(a0),a1
    moveq #4,d6

erase:
    clr.l (a1)+
    dbra d6,erase

continue_scan:
    lea 32(a0),a0
    dbra d7,scan
    tst.w COUNT(a5)
    beq without_line_local
    bsr dispatch

score_standard:
    move.w COUNT(a5),d1
    add.w d1,d1
    subq.w #2,d1
    add.w STREAK(a5),d1
    move.w d1,STREAK(a5)
    moveq #0,d0
    move.w LV(a5),d0
    add.w COUNT(a5),d0
    addq.w #3,d0
    lsr.w #2,d0
    add.w DROP(a5),d0
    mulu COUNT(a5),d0
    mulu STREAK(a5),d0
    tst.w FULL(a5)
    beq score_ok
    lea BRAVO1,a0
    cmpi.l #J1,FOE(a5)
    bne bravo_triggered
    lea BRAVO2,a0

bravo_triggered:
    move.w #204,(a0)
    cmpi.b #2,PLAYERS
    beq bonus_duel
    lsl.l #2,d0
    bra score_ok

bonus_duel:
    moveq #0,d0

score_ok:
    tst.w END_AGE
    bne end_points
    add.l PTS(a5),d0
    move.l d0,PTS(a5)
    lea THRESHOLDS,a0
    moveq #0,d1

note:
    cmp.l (a0)+,d0
    bcs note_ok
    addq.w #1,d1
    cmpi.w #17,d1
    bcs note

note_ok:
    move.w d1,56(a5)
    move.w COUNT(a5),d0
    add.w LV(a5),d0
    cmpi.w #999,d0
    bcs level
    move.w #999,d0

level:
    move.w d0,LV(a5)
    cmpi.b #1,PLAYERS
    bne end_points
    jsr END_PASSAGE

end_points:
    move.w #40,PH(a5)
    move.w #40,WAIT(a5)
    jmp SO_CLEARED

without_line_local:
    lea SO_CONTINUE,a0
    cmpi.l #J1,FOE(a5)
    bne without_continue
    addq.w #1,a0

without_continue:
    clr.b (a0)
    move.w #1,STREAK(a5)
    bra waiting

compact:
    moveq #19,d0
    bsr sound
    move.w COUNT(a5),d0
    move.w d0,RELEASED
    tst.w USED(a5)
    beq without_activation
    bsr schedule

without_activation:
    move.w COUNT(a5),d0
    add.w LINES(a5),d0
    move.w d0,LINES(a5)
    lea ROW+32(a5),a0
    move.l a0,a1
    moveq #20,d7

examine:
    cmpi.w #$fffe,(a0)
    beq ignore
    moveq #7,d6

copy_local:
    move.l (a0)+,(a1)+
    dbra d6,copy_local
    bra next_rank

ignore:
    lea 32(a0),a0

next_rank:
    dbra d7,examine
    move.w COUNT(a5),d7
    subq.w #1,d7

complete:
    lea WALLS+32,a0
    moveq #7,d6

clean:
    move.l (a0)+,(a1)+
    dbra d6,clean
    dbra d7,complete

waiting:
    move.w #60,PH(a5)
    move.w OP_ARE,WAIT(a5)
    rts

load:
    move.w #1,INC
    move.w #$8200,ADDR
    lea DATA,a1
    moveq #0,d0
    move.w #511,d7

hide:
    move.w d0,(a1)
    dbra d7,hide
    move.w #$7000,ADDR
    move.w #1279,d7

bgzero:
    move.w d0,(a1)
    dbra d7,bgzero
    move.b #0,WATCH
    tst.b CABINET
    beq plans_normal
    tst.b PLAYERS
    bne plans_normal
    move.w #0,$2ffff0
    bra already_charge

plans_normal:
    lea PAL0,a0
    tst.b PLAYERS
    beq copy
    lea PAL1,a0
    cmpi.b #1,PLAYERS
    beq copy
    lea PAL2,a0

copy:
    lea $400200,a2
    move.w #279,d7

copypal:
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    dbra d7,copypal
    move.w #64,d1
    moveq #19,d7

column:
    move.w d1,ADDR
    moveq #27,d6

internal:
    move.w (a0)+,(a1)
    dbra d6,internal
    addi.w #64,d1
    dbra d7,column
    clr.l $100150
    tst.b CABINET
    bne palettes_game
    tst.b PLAYERS
    bne already_charge

palettes_game:
    lea MOVING_PAL,a0
    lea $4013a0,a2
    move.w #195,d7

copy_moving:
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    dbra d7,copy_moving

already_charge:
    move.w #$8001,ADDR
    move.w #379,d7

zoom:
    move.w #$0fff,(a1)
    dbra d7,zoom
    tst.b CABINET
    beq drawing_plan
    tst.b PLAYERS
    beq without_timer

drawing_plan:
    move.w #$8401,ADDR
    moveq #19,d7
    moveq #0,d1

coordx:
    move.w d1,(a1)
    addi.w #$800,d1
    dbra d7,coordx
    move.w #$8201,ADDR
    moveq #19,d7

coordy:
    move.w #$f80e,(a1)
    dbra d7,coordy
    tst.b PLAYERS
    beq without_timer
    cmpi.b #2,PLAYERS
    beq place_duel
    move.w FRAME+2,ORIGIN_INVITE
    subi.w #19,ORIGIN_INVITE
    cmpi.w #169,COUNTIN
    bne with_timer
    addi.w #44,ORIGIN_INVITE
    bra with_timer

place_duel:
    bsr place_gauges

with_timer:
    bsr place_timer

without_timer:
    move.w #32,INC
    rts

place_gauges:
    lea FRAMES,a0
    move.w #$8400+FRAME1,ADDR
    moveq #COUNT_GAUGES-1,d7

frames_x:
    move.w (a0)+,(a1)
    dbra d7,frames_x
    move.w #$8200+FRAME1,ADDR
    moveq #COUNT_GAUGES-1,d7

frames_y:
    move.w (a0)+,(a1)
    dbra d7,frames_y
    move.w #FRAME1*64,d0
    moveq #COUNT_GAUGES-1,d7

frames_tiles:
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addi.w #64,d0
    dbra d7,frames_tiles
    move.w #$8400+BAR1,ADDR
    moveq #3,d7

bars_x:
    move.w #111*128,(a1)
    dbra d7,bars_x
    moveq #3,d7

bars_x2:
    move.w #201*128,(a1)
    dbra d7,bars_x2
    move.w #$8200+BAR1,ADDR
    moveq #1,d7

bars_y:
    move.w #(496-128)*128+1,(a1)
    move.w #(496-136)*128+1,(a1)
    move.w #(496-136)*128+2,(a1)
    move.w #(496-168)*128+2,(a1)
    dbra d7,bars_y
    move.w #BAR1*64,ADDR
    move.w #511,d7

bars_empty:
    move.w #0,(a1)
    dbra d7,bars_empty
    rts

place_timer:
    lea DETAILS,a0
    move.w #$8400+BACKDROP,ADDR
    moveq #COUNT_BACKDROP-1,d7

detail_x:
    move.w (a0)+,(a1)
    dbra d7,detail_x
    move.w #$8200+BACKDROP,ADDR
    moveq #COUNT_BACKDROP-1,d7

detail_y:
    move.w #(496-202)*128+2,(a1)
    dbra d7,detail_y
    move.w #BACKDROP*64,d0
    moveq #COUNT_BACKDROP-1,d7

detail_tiles:
    move.w d0,ADDR
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    move.w (a0)+,(a1)
    addi.w #64,d0
    dbra d7,detail_tiles
    lea SILVER,a0
    tst.b TWENTY
    beq palette_timer
    lea OR20G,a0

palette_timer:
    lea $401fe2,a2
    moveq #12,d7

tints_timer:
    move.w (a0)+,(a2)+
    dbra d7,tints_timer
    move.w #$8400+TIMER,ADDR
    lea TIMER_X,a0
    moveq #7,d7

timer_x:
    move.w (a0)+,(a1)
    dbra d7,timer_x
    move.w #(496-206)*128+1,d0
    cmpi.b #1,PLAYERS
    beq line_timer
    addi.w #128,d0

line_timer:
    move.w #$8200+TIMER,ADDR
    moveq #7,d7

timer_y:
    move.w d0,(a1)
    dbra d7,timer_y
    move.w #TIMER*64,d0
    moveq #7,d7

init_timer:
    move.w d0,ADDR
    move.w #DIGIT,(a1)
    move.w #$ff00,(a1)
    addi.w #64,d0
    dbra d7,init_timer
    move.w #(TIMER+2)*64,ADDR
    move.w #DIGIT+10,(a1)
    move.w #(TIMER+5)*64,ADDR
    move.w #DIGIT+10,(a1)
    rts

stopwatch:
    move.w #64,INC
    move.w #TIMER*64,ADDR
    moveq #0,d0
    move.w MINUTES,d0
    cmpi.w #100,d0
    bcs show_minutes
    divu #100,d0
    swap d0
    andi.l #$ffff,d0

show_minutes:
    bsr two_digits
    move.w #(TIMER+3)*64,ADDR
    moveq #0,d0
    move.w SECONDS,d0
    bsr two_digits
    move.w #(TIMER+6)*64,ADDR
    move.w FRAC,d0
    mulu #100,d0
    divu #60,d0
    andi.l #$ffff,d0
    bsr two_digits
    move.w #32,INC
    rts

two_digits:
    divu #10,d0
    addi.w #DIGIT,d0
    move.w d0,DATA
    swap d0
    addi.w #DIGIT,d0
    move.w d0,DATA
    rts
; @timing fixed

display_verdict:
    cmpi.w #8,SESSION
    bcs display
    tst.w MG_TIE
    bne display
    cmpi.w #1,MG_CONTINUE
    beq background_left
    cmpi.w #20,1024+PH(a6)
    bne display
    tst.w 1024+VIEW(a6)
    bne display
    bsr light_items
    move.l a6,a5
    move.w #$7046,d7
    bsr well
    bra well_received

background_left:
    cmpi.w #20,PH(a6)
    bne display
    tst.w VIEW(a6)
    bne display
    bsr light_items
    bra well_right

display:
    cmpi.b #2,PLAYERS
    beq dual
    move.l a6,a5
    bsr badge
    jsr NEW_BACKGROUND
    move.w #$71e6,d7
    bsr well
    bra hud

dual:
    bsr light_items
    move.l a6,a5
    move.w #$7046,d7
    bsr well

well_right:
    lea 1024(a6),a5
    move.w #$7386,d7
    bsr well
    cmpi.w #8,ACTIVE(a6)
    bne well_received
    move.l a6,a5
    move.w #$7046,d7
    bsr place_pair

well_received:
    move.l a6,a5
    move.w #$7046,d7
    lea DATA,a1
    bsr projection
    lea 1024(a6),a5
    move.w #$7386,d7
    lea DATA,a1
    bsr projection
    tst.l $100150
    beq shown_versus
    bsr stacks_projected
    bra shown_versus
; @timing relax

field:
    bsr filter
    tst.w CFG_HIDE
    beq op_display_ok
    jsr op_video

op_display_ok:
    clr.w GHOST(a5)
    cmpi.w #20,PH(a5)
    bne nonactive
    bsr position
    cmpi.b #2,CFG_GHOST
    beq active
    tst.b TWENTY
    bne active
    cmpi.w #16,VIEW(a5)
    beq active
    tst.b CFG_GHOST
    bne op_ghost_on
    cmpi.w #100,LV(a5)
    bcc active

op_ghost_on:
    bsr floor
    move.w d1,d3
    cmpi.w #$220,SPECIAL(a5)
    beq shadow_near
    cmpi.w #$250,SPECIAL(a5)
    beq shadow_near
    cmpi.w #13,VIEW(a5)
    beq shadow_near
    cmpi.w #14,VIEW(a5)
    bne shadow_grid

shadow_near:
    addq.w #1,d3
    bra limit_shadow

shadow_grid:
    addq.w #3,d3

limit_shadow:
    cmp.w YY(a5),d3
    bgt active
    move.w d1,GHOST(a5)
    move.w PI(a5),d6
    addi.w #112,d6
    bsr color_player
    bsr paint

active:
    bsr position
    move.w PI(a5),d6
    addi.w #96,d6
    bsr color_player
    bra drawn_special

color_player:
    cmpi.w #$220,SPECIAL(a5)
    bne check_giant
    andi.w #$f0,d6
    ori.w #9,d6
    bra color_well

check_giant:
    cmpi.w #$250,SPECIAL(a5)
    bne color_well
    andi.w #16,d6
    ori.w #64,d6

color_well:
    cmpi.w #$7386,d7
    bne do_return
    ori.w #128,d6
    rts

drawn_special:
    bsr paint
    bra draw

nonactive:
    cmpi.w #30,PH(a5)
    bne draw
    bsr position
    move.w PI(a5),d6
    addi.w #96,d6
    bsr color_player
    bsr paint

draw:
    bra compose_grid

time:
    tst.b $10012a
    beq clock
    clr.b $10012a
    rts

clock:
    addq.w #1,FRAC
    cmpi.w #60,FRAC
    bcs do_return
    clr.w FRAC
    addq.w #1,SECONDS
    cmpi.w #60,SECONDS
    bcs do_return
    clr.w SECONDS
    addq.w #1,MINUTES
    rts

shard_solo:
    move.w #1,$2ffff0
    lea FIRE_SOLO,a3
    move.w P_TONE,d0
    add.w d0,d0
    adda.w (a3,d0.w),a3
    move.w BACKDROP_ACTIVE,d0
    mulu #60,d0
    add.w d3,d0
    lsl.w #4,d0
    lea POSES_SOLO+1,a0
    adda.w d0,a0
    lea $400000+241*32+2,a2
    move.w d0,-(a7)
    bsr.s shard_copy
    lea BURST_CENTER+1,a0
    adda.w (a7)+,a0
    lea $400000+242*32+2,a2
    bsr.s shard_copy
    move.w #0,$2ffff0
    rts

shard_copy:
    moveq #14,d0
    moveq #0,d1

shard_color:
    move.b (a0)+,d1
    add.w d1,d1
    move.w (a3,d1.w),(a2)+
    moveq #0,d1
    dbra d0,shard_color
    rts

sliding_solo:
    move.w #1,INC
    lea DATA,a1
    moveq #0,d0
    move.w #$8200+BACKDROP,ADDR
    moveq #BLOCKS1+20-BACKDROP-1,d1

join_top:
    move.w d0,(a1)
    dbra d1,join_top
    move.w #$8200+BLOCKS1+23,ADDR
    move.w #379-BLOCKS1-23,d1

join_continue:
    move.w d0,(a1)
    dbra d1,join_continue
    move.w #$8000+BACKDROP,ADDR
    move.w #379-BACKDROP,d1
    move.w #$fff,d0

join_sizes:
    move.w d0,(a1)
    dbra d1,join_sizes
    lea MOVING_PAL,a0
    lea $400000+157*32,a2
    move.w #783,d1

join_moving:
    move.l (a0)+,(a2)+
    dbra d1,join_moving
    rts

sliding_background:
    lea PAL2,a0
    lea $400200,a2
    move.w #181,d0

join_palettes:
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    move.l (a0)+,(a2)+
    dbra d0,join_palettes
    lea DATA,a1
    move.w #1,INC
    lea PAL2+4480+392,a0
    move.w #512,d1
    moveq #5,d2

join_cards:
    move.w d1,ADDR
    moveq #27,d0

join_words:
    move.w (a0)+,(a1)
    dbra d0,join_words
    addi.w #64,d1
    dbra d2,join_cards
    rts

restore_duel:
    move.w #1,INC
    lea DATA,a1
    move.w #$8200+PROJ1,ADDR
    moveq #13,d1
    moveq #0,d0

restore_clear:
    move.w d0,(a1)
    dbra d1,restore_clear
    lea PAL2,a0
    lea $400200,a2
    lea PAL2+4480,a3
    moveq #64,d6
    moveq #6,d7

restore_slice:
    move.l a0,a4
    move.l a2,a5
    move.l a3,a6
    move.w d6,d1
    moveq #19,d2

restore_top:
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.l (a4)+,(a5)+
    move.w d1,ADDR
    move.w (a6)+,(a1)
    move.w (a6)+,(a1)
    move.w (a6)+,(a1)
    move.w (a6)+,(a1)
    adda.w #192,a4
    adda.w #192,a5
    adda.w #48,a6
    addi.w #64,d1
    dbra d2,restore_top
    adda.w #32,a0
    adda.w #32,a2
    addq.l #8,a3
    addq.w #4,d6
    dbra d7,restore_slice
    bsr place_gauges
    bra place_timer

first_draw_duel:
    addq.w #1,MG_TICK
    move.l RNGFX,d0
    bsr draw_shared
    bsr draw_shared
    cmpi.w #2,MG_FIRST
    bne draw_saved
    bra draw_well

draw_shared:
    bsr generate
    move.l d0,d3
    swap d3
    andi.w #32767,d3
    addq.w #1,d3
    add.w MG_SEED,d3
    move.w d3,MG_SEED
    rts

random_challenge:
    tst.w MG_AGE
    beq do_return
    addq.w #1,MG_TICK
    move.l RNGFX,d0
    bsr draw_shared
    move.w COUNTIN,d6
    cmpi.w #100,d6
    beq draw_unified
    bcs draw_pair_local
    cmpi.w #101,d6
    beq draw_saved
    cmpi.w #220,d6
    beq draw_saved
    add.w MG_FIRST,d6
    cmpi.w #213,d6
    bne draw_well
    lea $10a700,a4
    move.w #279,d6

draw_sparks:
    bsr generate
    move.l d0,(a4)+
    dbra d6,draw_sparks

draw_well:
    move.w MG_AGE,d6
    subq.w #1,d6
    bra shuffle_well

draw_pair_local:
    moveq #1,d6

shuffle_well:
    bsr generate
    dbra d6,shuffle_well

draw_saved:
    move.l d0,RNGFX
    rts

draw_unified:
    move.l d0,RNGFX
    moveq #0,d7
    move.w MG_SEED,d7

first_shape:
    move.l d7,d0
    bsr generate
    move.l d0,d7
    bsr index
    cmpi.w #3,d0
    beq first_shape
    cmpi.w #4,d0
    beq first_shape
    cmpi.w #7,d0
    beq first_shape
    tst.w OP_DOUBLE
    bne op_already_drawn
    move.w d0,J1+NX
    move.w d0,J2+NX
    move.b d0,J1+52
    move.b d0,J2+52
    move.l d7,J1+SEQ
    move.l d7,J2+SEQ
    tst.b CFG_SEQ
    beq op_already_drawn
    move.l d7,a3
    jsr op_independent

op_already_drawn:
    move.l RNGFX,SO_RANDOM
    lea $101000,a6
    bsr archive
    lea $101800,a6
    bra archive

generate:
    move.l d0,d1
    move.l d0,d2
    mulu #$4e6d,d0
    mulu #$41c6,d1
    swap d2
    mulu #$4e6d,d2
    add.w d2,d1
    swap d1
    andi.l #$ffff0000,d1
    add.l d1,d0
    addi.l #12345,d0
    rts

index:
    lsr.l #8,d0
    lsr.l #2,d0
    andi.l #$7fff,d0
    divu #7,d0
    swap d0
    addq.w #2,d0
    rts

launch:
    move.l SEQ(a5),d0
    bsr generate
    move.l d0,SEQ(a5)
    bra index

draw_local:
    moveq #2,d7

trial:
    bsr launch
    cmp.b 52(a5),d0
    beq resume
    cmp.b 53(a5),d0
    beq resume
    cmp.b 54(a5),d0
    beq resume
    cmp.b 55(a5),d0
    bne keep

resume:
    bsr launch
    dbra d7,trial

keep:
    move.w d0,NX(a5)
    move.b 54(a5),55(a5)
    move.b 53(a5),54(a5)
    move.b 52(a5),53(a5)
    move.b d0,52(a5)
    rts

gray:
    cmpi.w #110,PH(a5)
    bcs do_return
    bne after_overflow
    bsr position
    bsr tint
    bsr paint

after_overflow:
    cmpi.w #112,PH(a5)
    bne line_gray
    subq.w #1,CHECK(a5)
    bne do_return
    move.w #111,PH(a5)
    cmpi.w #21,COUNT(a5)
    beq line_gray_ended
    rts

line_gray:
    cmpi.w #20,COUNT(a5)
    bcs line_gray_visible
    cmpi.b #2,PLAYERS
    bne do_return
    cmpi.w #21,COUNT(a5)
    beq line_gray_ended
    addq.w #1,COUNT(a5)
    move.w #112,PH(a5)
    move.w #4,CHECK(a5)
    rts

line_gray_ended:
    move.w #117,PH(a5)
    rts

line_gray_visible:
    addq.w #1,COUNT(a5)
    move.w COUNT(a5),d1
    lsl.w #5,d1
    lea ROW+2(a5),a0
    adda.w d1,a0
    move.w #$e001,d2
    moveq #9,d1

gray_cells:
    tst.w (a0)
    beq gray_empty
    move.w d2,(a0)

gray_empty:
    addq.l #2,a0
    dbra d1,gray_cells
    move.w #112,PH(a5)
    move.w #4,CHECK(a5)
    rts

archive:
    lea J1,a0
    move.l a6,a1
    moveq #0,d6
    cmpi.b #2,PLAYERS
    bne copy_player
    moveq #1,d6

copy_player:
    moveq #12,d7

copy_block:
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    dbra d7,copy_block
    adda.w #160,a0
    adda.w #160,a1
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    move.l (a0)+,(a1)+
    dbra d6,copy_player
    tst.w COUNTIN
    bne do_return
    move.l a6,a5
    move.w #$71e6,d7
    cmpi.b #2,PLAYERS
    bne field
    move.w #$7046,d7
    bsr field
    lea 1024(a6),a5
    move.w #$7386,d7
    bsr field
    bra prepare_exchange

signal_solo:
    move.w #1,INC
    lea DATA,a1
    move.w #SIGNAL_LAUNCH,d6
    move.w #11*256,d7
    move.w #(503-110)*128+2,d3
    tst.w d0
    beq hide_signal
    cmpi.w #83,d0
    bcs letters_go
    subi.w #84,d0
    moveq #6,d1
    lea SIGNAL_READY,a0
    bra letters_clock

letters_go:
    addi.w #10,d6
    moveq #1,d1
    lea SIGNAL_GO,a0

letters_clock:
    cmpi.w #80,d0
    bhi hide_signal
    cmpi.w #56,d0
    bcs letters_stable
    neg.w d0
    addi.w #80,d0
    bra letters_shade

letters_stable:
    cmpi.w #25,d0
    bcc show_launch
    cmpi.w #6,d1
    bne letters_shade
    adda.w #700,a0

letters_shade:
    move.w d1,$2ffff0
    mulu #28,d0
    adda.w d0,a0
    lea $400000+188*32+2,a2
    moveq #6,d0

ink_signal:
    move.l (a0)+,(a2)+
    dbra d0,ink_signal
    move.w #0,$2ffff0
    move.w #188*256,d7
    bra show_launch

hide_signal:
    moveq #0,d3

show_launch:
    move.w #SIGNAL_SOLO,d1
    move.w #120*128,d2
    moveq #1,d4
    moveq #4,d5
    jsr banner
    move.w #32,INC
    rts
