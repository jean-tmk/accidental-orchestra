module Temperament

const MIDI = [60, 62, 64, 67, 69, 72, 74, 76]
frequency(note; concert_a=440.0) = concert_a * 2.0^((note - 69) / 12)
const SCALE = frequency.(MIDI)

function drift(scale, movement, pointer_speed)
    cents = sin.(eachindex(scale) .* (movement + 1)) .* min(pointer_speed, 1) .* 7
    scale .* 2.0 .^ (cents ./ 1200)
end

function stereo_position(index, count)
    count <= 1 && return 0.0
    -1.0 + 2.0 * (index - 1) / (count - 1)
end

export SCALE, drift, stereo_position
end
