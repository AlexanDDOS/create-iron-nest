-- Synaxis bridge
synaxis_bridge = peripheral.find('cc_synaxis_bridge')

-- Display links for different panels
dl_left  = peripheral.wrap('left')
dl_right = peripheral.wrap('right')
dl_top   = peripheral.wrap('top')

function display(text, dl, line)
    dl.setCursorPos(1, line or 1)
    dl.clearLine()
    dl.write(text)
    dl.update()
end

function displaySynaxisData(name, dl, format, line)
    local v
    if name:sub(1,1) == '-' then
        -- Value negation
        v = synaxis_bridge.get(name:sub(2))
        if type(v) == 'number' then
            v = -v
        elseif type(v) == 'boolean' then
            v = not v
        end
    else
        v = synaxis_bridge.get(name)
    end
    display(string.format(format or '%s', v), dl, line)
end

function getBearing(yaw, offset)
    if yaw == nil then
        local pos = sublevel.getLogicalPose()
        yaw = select(2, pos.orientation:toEuler())
    end
    if offset == nil then
        offset = 90
    end
    yaw = (-math.deg(yaw) - offset) % 360
    return yaw
end

while true do
    -- Synaxis Data Translation
    displaySynaxisData('-left_elevation', dl_left, '%05.2f')
    displaySynaxisData('-right_elevation', dl_right, '%05.2f')
    -- Bearing Measurement
    local pilot_yaw = synaxis_bridge.get('pilot_bearing')
    assert(pilot_yaw ~= nil)
    display(string.format('%05.1f', getBearing()), dl_top)
    display(string.format('%05.1f', getBearing(pilot_yaw, 180)), dl_top, 2)
    -- Loop Delay
    sleep(0.05)
end
