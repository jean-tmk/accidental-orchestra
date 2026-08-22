local Dynamics = {}
local curves = { whisper = 0.24, room = 0.48, bright = 0.68, arrival = 0.86 }

function Dynamics.velocity(speed, distance)
  local energy = math.min(1, math.max(0, speed * 0.7 + distance * 0.3))
  if energy < 0.2 then return curves.whisper end
  if energy < 0.5 then return curves.room end
  if energy < 0.8 then return curves.bright end
  return curves.arrival
end

function Dynamics.envelope(voice, tempo)
  local beat = 60 / tempo
  local shapes = {
    glass = { attack = 0.006, hold = beat * 0.10, release = beat * 1.2 },
    strings = { attack = 0.025, hold = beat * 0.45, release = beat * 1.8 },
    brass = { attack = 0.018, hold = beat * 0.28, release = beat * 0.9 },
    percussion = { attack = 0.002, hold = beat * 0.02, release = beat * 0.2 }
  }
  return shapes[voice] or shapes.strings
end

return Dynamics
