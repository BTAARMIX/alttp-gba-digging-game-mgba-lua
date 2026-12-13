-- mGBA Lua Script: The Legend of Zelda: A Link to the Past (GBA) - Dark World Digging Game
-- Automatically digs 37 obstacle-free holes using TAS-like wall/obstacle grid realignment.
-- Usage: Wedge Link in the bottom-right corner right at the field entrance (to the right of the attendant),
-- pay 80 Rupees, then type go() in the mGBA Scripting console.

local SHOVEL_KEY = C.GBA_KEY.A

local active = false
local frame = 0
local total_holes = 0
local step_holes = 0
local step_index = 1
local turn_done = false
local contact_phase = false

-- Calibrated path (11f straight, 16f horizontal turn, 14f up turn, 10f obstacle bump for grid alignment)
local steps = {
    {type = "enter", dir = C.GBA_KEY.UP,    frames = 16},
    {type = "dig",   dir = C.GBA_KEY.UP,    holes = 5,  turn = 0,  spacing = 11, contact = 10},
    {type = "dig",   dir = C.GBA_KEY.RIGHT, holes = 8,  turn = 16, spacing = 11, contact = 0},
    {type = "dig",   dir = C.GBA_KEY.UP,    holes = 2,  turn = 14, spacing = 11, contact = 10},
    {type = "dig",   dir = C.GBA_KEY.LEFT,  holes = 7,  turn = 16, spacing = 11, contact = 0},
    {type = "dig",   dir = C.GBA_KEY.DOWN,  holes = 1,  turn = 16, spacing = 11, contact = 10},
    {type = "dig",   dir = C.GBA_KEY.LEFT,  holes = 5,  turn = 16, spacing = 11, contact = 10},
    {type = "dig",   dir = C.GBA_KEY.DOWN,  holes = 5,  turn = 16, spacing = 11, contact = 10},
    {type = "dig",   dir = C.GBA_KEY.RIGHT, holes = 12, turn = 16, spacing = 11, contact = 10},
    {type = "dig",   dir = C.GBA_KEY.UP,    holes = 6,  turn = 14, spacing = 11, contact = 0}
}

-- Type go() in the mGBA console to start
function go()
    active = true
    frame = 0
    total_holes = 0
    step_holes = 0
    step_index = 1
    turn_done = false
    contact_phase = false
    console:log(">>> GO! Automated 37-hole Digging Game run started... <<<")
end

-- Type stop() in the mGBA console to halt immediately
function stop()
    active = false
    emu:clearKeys(0x3FF)
    console:log("||| SCRIPT STOPPED |||")
end

function main_loop()
    if not active then return end

    local step = steps[step_index]
    if not step then
        stop()
        return
    end

    frame = frame + 1
    emu:clearKeys(0x3FF)

    -- Initial field entry
    if step.type == "enter" then
        if frame <= step.frames then
            emu:addKey(step.dir)
        else
            frame = 0
            step_index = step_index + 1
        end
        return
    end

    -- Obstacle/wall bump to realign Link on the 16x16 grid
    if contact_phase then
        if frame <= step.contact then
            emu:addKey(step.dir)
        else
            contact_phase = false
            turn_done = false
            step_holes = 0
            frame = 0
            step_index = step_index + 1
        end
        return
    end

    -- Axis-change turn compensation
    if step.turn > 0 and not turn_done then
        if frame <= step.turn then
            emu:addKey(step.dir)
            return
        else
            turn_done = true
            frame = 1
        end
    end

    local esp = step.spacing or 11

    if frame >= 1 and frame <= 3 then
        emu:addKey(SHOVEL_KEY)
        if frame == 1 then
            total_holes = total_holes + 1
            step_holes = step_holes + 1
            console:log("Hole #" .. total_holes .. " / 37")
        end
    elseif frame == 36 then
        -- Auto-stop at hole #37
        if total_holes >= 37 then
            console:log(">>> 37 HOLES REACHED! Auto-stopping. <<<")
            stop()
            return
        end

        if step_holes >= step.holes then
            if step.contact and step.contact > 0 then
                contact_phase = true
                frame = 0
            else
                turn_done = false
                step_holes = 0
                frame = 0
                step_index = step_index + 1
            end
            return
        end
    elseif frame > 36 and frame <= (36 + esp) then
        emu:addKey(step.dir)
    elseif frame > (36 + esp) then
        frame = 0
    end
end

callbacks:add("frame", main_loop)
console:log("ALTTP GBA Digging Game script ready! Wedge Link at the entrance, pay 80 Rupees, and type go()")
