-- Boot with a fresh MVS backup RAM and the Euro BIOS. Only input ports are driven.
local m = manager.machine
local cpu = m.devices[":maincpu"].spaces.program
local function byte(a) return cpu:read_u8(a) end
local function word(a) return cpu:read_u16(a) end
local function long(a) return cpu:read_u32(a) end
local frames, time, failures = 0, nil, 0

local function check(ok, label)
    if not ok then
        print("FAIL", time, label)
        failures = failures + 1
    end
end

local function press(at, duration, port, field)
    if time == at or time == at + duration then
        m.ioport.ports[port].fields[field]:set_value(time == at and 1 or 0)
    end
end

local function start(at, player)
    press(at, 5, ":edge:joy:START", player == 1 and "1 Player Start" or "2 Players Start")
end

local function state(at, credits, mask)
    if time ~= at then return end
    check(byte(0xd00034) == credits, "BIOS credits")
    check(byte(0x100129) == mask, "player mask")
    check(byte(0x10010a) == (mask == 3 and 2 or mask), "game mode")
    print("Frame", time, "credits", byte(0xd00034), "players", byte(0x100129))
end

-- Keep the subscription alive until exit.
smoke_test = emu.add_machine_frame_notifier(function()
    frames = frames + 1
    if not time then
        if frames > 1800 then
            print("FAIL: title timeout")
            m:exit()
            return
        end
        if long(0x10017c) ~= 0x54474d31 or byte(0x100128) ~= 1 or word(0x100180) ~= 1655 then return end
        time = 0
    end
    if long(0x10017c) == 0x54474d31 then check(long(0x100104) == 0, "frame overrun") end
    start(34, 1)
    start(58, 2)
    state(90, 0, 0)
    press(165, 6, ":AUDIO_COIN", "Coin 1")
    state(199, 1, 0)
    start(230, 1)
    state(263, 0, 1)
    if time == 415 then check(word(0x100200) == 20, "solo piece") end
    start(425, 2)
    state(447, 0, 1)
    press(469, 4, ":edge:joy:JOY1", "P1 Left")
    if time == 472 then check((byte(0x10021e) & 4) ~= 0, "P1 input") end
    press(609, 6, ":AUDIO_COIN", "Coin 1")
    start(639, 1)
    state(664, 1, 1)
    start(789, 2)
    state(817, 0, 3)
    if time == 1090 then
        check(word(0x100200) == 20 and word(0x100600) == 20, "versus pieces")
        print(failures == 0 and "TGM SMOKE PASS" or "TGM SMOKE FAIL", failures)
        m:exit()
    end
    time = time + 1
end)
