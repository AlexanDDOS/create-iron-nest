-- Pilot Monitor
local mon = peripheral.find("monitor")
if mon == nil then
    error("Monitor not found")
else
    mon.clear()
    mon.setTextScale(0.5)
end

-- Stressometer
local stm = peripheral.find("Create_Stressometer")
if stm == nil then
    error("Stressometer not found")
end

-- Synaxis Bridge
local sab = peripheral.find("cc_synaxis_bridge")
if sab == nil then
    error("Synaxis Bridge not found")
end

-- Open Rednet connection
rednet.open("back")

-- Get the current angles of the hull in radians
function getAngles()
    local pos = sublevel.getLogicalPose()
    return pos.orientation:toEuler()
end

-- Convert bearing phi to degrees in range [0; 360)
function yawDeg(phi)
    phi = (360 + math.deg(phi)) % 360
    phi = (360 - phi - 180) % 360 -- Bearing correction to the North
    return phi
end

-- Get the current horizontal speed in m/s
function getSpeed()
    local vel = sublevel.getLinearVelocity()
    local speed = math.sqrt(vel.x ^ 2 + vel.z ^ 2)
    return speed
end

-- Write on monitor with specified colors
function showColored(text, fg, bg)
    -- Back up the current colors
    local old_fg = mon.getTextColor()
    local old_bg = mon.getBackgroundColor()
    -- Change the colors to the specified ones
    mon.setTextColor(fg or old_fg)
    mon.setBackgroundColor(bg or old_bg)
    -- Write the text
    mon.write(text)
    -- Recover the old colors
    mon.setTextColor(old_fg)
    mon.setBackgroundColor(old_bg)
end

-- Show gear panel
function showGear()
    local bg = mon.getBackgroundColor()
    local parked = sab.get("parked")
    mon.write(string.rep(' ', 2))
    if parked then
        showColored('P', bg, colors.red)
    else
        showColored('P', colors.red)
    end
    mon.write(' ')
    if sab.get("drive") < 0.0 then
        showColored('R', bg, colors.orange)
    else
        showColored('R', colors.orange)
    end
    mon.write(' ')
    for i = 1, 3 do
        local ch = tostring(i)
        if not parked and sab.get("gear") == i then
            showColored(ch, bg, colors.white)
        else
            mon.write(ch)
        end
        mon.write(' ')
    end
    if sab.get("gallop") then
        showColored('G', bg, colors.cyan)
    else
        showColored('G', colors.cyan)
    end
end

print("Telemetry is running")
while true do
    -- Form a telemetry message
    local msg = {}
    local pitch, yaw, roll = getAngles()
    msg.pitch = pitch
    msg.bearing = yaw
    msg.roll = roll
    msg.speed = getSpeed()
    msg.stress = stm.getStress()
    msg.stressCapacity = stm.getStressCapacity()
    
    -- Display telemtry on the pilot monitor
    mon.clear()
    
    -- Orientation & stabilization
    mon.setCursorPos(1, 1)
    mon.write(string.format("Heading: %05.1f°", yawDeg(yaw)))
    mon.setCursorPos(1, 2)
    mon.write(string.format("Roll:   %+06.2f°", math.deg(roll)))
    mon.setCursorPos(1, 3)
    mon.write(string.format("Pitch:  %+06.2f°", -math.deg(pitch)))
    mon.setCursorPos(1, 4)
    if sab.get("stabilization") then
        mon.setTextColor(colors.yellow)
        mon.write("Stable:  ON")
    else
        mon.write("Stable:  OFF")
    end
    mon.setTextColor(colors.white)
    
    -- Speed & gear
    mon.setCursorPos(1, 6)
    mon.write(string.format("Speed: %04.1f m/s", msg.speed))
    mon.setCursorPos(1, 7)
    showGear()
    
    -- Stress
    mon.setCursorPos(1, 9)
    if msg.stressCapacity == 0 then
        mon.setTextColor(colors.red)
        if msg.stress == 0 then
            mon.write(" Engine is off")
        else
            mon.write(string.format("Stress: %4d su", msg.stress))
        end
        mon.setTextColor(colors.white)
    else
        mon.write(string.format("Stress: %4d su", msg.stress))
    end
    
    -- Send data over Rednet
    rednet.broadcast(msg)
end

