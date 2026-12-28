-- Gun elevation controller
-- For the left gun
SPEED_FINE = 10 / 6  -- Speed for fine tuning (deg/sec)
-- For the right gun (idk why they differ)
SPEED_FINE = 2.5  -- Speed for fine tuning (deg/sec)

-- Input history
prev_lever_val = 0 -- Previous lever input
angle = 0  -- Target angle

function loop()
  -- Input data
  local in_lever = input.real("in_lever")
  local in_assemble = input.bool("in_assemble")
  -- Sersor data
  local in_angle = -input.real("in_angle")
  local in_assembled = input.bool("in_assembled")
  -- Assembly signals
  output.bool("assemble", (in_assemble or in_angle > 0.001))
  -- Angle recalculation
  if not in_assemble then
    angle = 0
  elseif in_lever ~= prev_lever_val then
    angle = in_lever * 4
    prev_lever_val = in_lever
  else
    if input.bool("in_up") then
      angle = math.min(in_angle + SPEED_FINE / 20, 60)
    elseif input.bool("in_down") and in_angle > 0 then
      angle = math.max(in_angle - SPEED_FINE / 20, 0)
    end
  end
  -- Update outputs
  output.real("angle", -angle)
end