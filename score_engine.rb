# frozen_string_literal: true

# Accidental Orchestra score engine
#
# This is the project's composition source of truth. The static GitHub Pages
# build uses the browser adapter in orchestra.js; this Ruby model defines the
# same scale, gestures, orchestration rules, movement names, and score grammar
# in a form that can also generate rehearsable text scores from the command line.

module AccidentalOrchestra
  Note = Data.define(:name, :midi, :frequency, :color)
  Gesture = Data.define(:name, :notes, :instrument, :density, :duration, :instruction)
  Event = Data.define(:tick, :gesture, :velocity, :pan, :source)

  PALETTE = %w[#f8eb67 #ff7ba8 #79c8ff #80dfc2 #a58aff].freeze
  SCALE = [
    Note.new(name: "C4", midi: 60, frequency: 261.63, color: PALETTE[0]),
    Note.new(name: "D4", midi: 62, frequency: 293.66, color: PALETTE[1]),
    Note.new(name: "E4", midi: 64, frequency: 329.63, color: PALETTE[2]),
    Note.new(name: "G4", midi: 67, frequency: 392.00, color: PALETTE[3]),
    Note.new(name: "A4", midi: 69, frequency: 440.00, color: PALETTE[4]),
    Note.new(name: "C5", midi: 72, frequency: 523.25, color: PALETTE[0]),
    Note.new(name: "D5", midi: 74, frequency: 587.33, color: PALETTE[1]),
    Note.new(name: "E5", midi: 76, frequency: 659.25, color: PALETTE[2])
  ].freeze

  MOVEMENTS = [
    "The Room Clears Its Throat",
    "Four Chairs Begin Negotiating",
    "A Small Parade for No Reason",
    "The Cursor Remembers a Waltz",
    "Every Window Hums in Agreement",
    "Encore for an Unfinished Email"
  ].freeze

  # The vocabulary is deliberately broad: a performance should move through
  # recognisable families without repeating the exact same musical sentence.
  GESTURES = [
    Gesture.new(name: "first glint", notes: %w[C4 E4 G4], instrument: :glass, density: 1, duration: 3, instruction: "let three bright points discover one another"),
    Gesture.new(name: "window rain", notes: %w[E5 D5 A4 G4], instrument: :glass, density: 2, duration: 4, instruction: "descend lightly along the far edge of the room"),
    Gesture.new(name: "polite constellation", notes: %w[C5 G4 D5 E4], instrument: :glass, density: 1, duration: 5, instruction: "leave more air than sound between each arrival"),
    Gesture.new(name: "cupboard stars", notes: %w[D4 A4 C5 E5], instrument: :glass, density: 3, duration: 4, instruction: "ring as if a cabinet opened onto the night"),
    Gesture.new(name: "blue teaspoon", notes: %w[G4 C5 G4 D5], instrument: :glass, density: 2, duration: 3, instruction: "make one domestic object briefly celestial"),
    Gesture.new(name: "soft alarm", notes: %w[A4 E5 D5 C5], instrument: :glass, density: 2, duration: 5, instruction: "announce nothing urgent with excellent clarity"),
    Gesture.new(name: "borrowed shimmer", notes: %w[E4 C5 D4 E5], instrument: :glass, density: 1, duration: 6, instruction: "allow the last note to belong to the next gesture"),
    Gesture.new(name: "ceiling chime", notes: %w[C4 G4 C5 E5], instrument: :glass, density: 2, duration: 4, instruction: "send the phrase upward and do not retrieve it"),
    Gesture.new(name: "paper horizon", notes: %w[C4 G4 A4 E4], instrument: :strings, density: 2, duration: 6, instruction: "draw one warm line from left margin to right"),
    Gesture.new(name: "folded waltz", notes: %w[C4 E4 A4 D4 E4 G4], instrument: :strings, density: 3, duration: 6, instruction: "crease every third beat without tearing it"),
    Gesture.new(name: "thread in sunlight", notes: %w[G4 A4 C5 E4], instrument: :strings, density: 1, duration: 7, instruction: "sustain until the color changes at the edge"),
    Gesture.new(name: "envelope tide", notes: %w[D4 E4 G4 C5 G4], instrument: :strings, density: 2, duration: 8, instruction: "advance, retreat, and leave the message unopened"),
    Gesture.new(name: "quiet scaffolding", notes: %w[C4 D4 G4 A4], instrument: :strings, density: 2, duration: 5, instruction: "hold the room up without appearing structural"),
    Gesture.new(name: "warm margin", notes: %w[E4 G4 A4 C5], instrument: :strings, density: 1, duration: 7, instruction: "write beside the melody rather than over it"),
    Gesture.new(name: "corridor current", notes: %w[A4 G4 E4 D4 C4], instrument: :strings, density: 2, duration: 6, instruction: "move steadily toward a door that is not visible"),
    Gesture.new(name: "unmailed cadence", notes: %w[D4 A4 G4 E4 C4], instrument: :strings, density: 2, duration: 8, instruction: "finish the thought but do not send it"),
    Gesture.new(name: "velvet opening", notes: %w[C4 C5 G4 E4], instrument: :brass, density: 1, duration: 5, instruction: "enter roundly, with no sharp corners"),
    Gesture.new(name: "afternoon banner", notes: %w[E4 G4 C5 D5], instrument: :brass, density: 2, duration: 4, instruction: "raise a flag for an event nobody scheduled"),
    Gesture.new(name: "hallway fanfare", notes: %w[C4 E4 G4 C5], instrument: :brass, density: 3, duration: 4, instruction: "celebrate the successful crossing of a corridor"),
    Gesture.new(name: "cushioned answer", notes: %w[A4 E4 D4 G4], instrument: :brass, density: 1, duration: 6, instruction: "respond warmly to a question that was not asked"),
    Gesture.new(name: "amber committee", notes: %w[D4 G4 A4 C5], instrument: :brass, density: 2, duration: 7, instruction: "reach consensus slowly and at a dignified volume"),
    Gesture.new(name: "round announcement", notes: %w[G4 C5 E5 D5], instrument: :brass, density: 2, duration: 5, instruction: "declare the obvious as though newly discovered"),
    Gesture.new(name: "curtain weather", notes: %w[E4 A4 C5 G4], instrument: :brass, density: 1, duration: 8, instruction: "gather at one side, then change the forecast"),
    Gesture.new(name: "late gold", notes: %w[C5 A4 E4 D4], instrument: :brass, density: 2, duration: 6, instruction: "arrive after the ending and improve it"),
    Gesture.new(name: "desk knock", notes: %w[C4 C4 G4], instrument: :percussion, density: 3, duration: 2, instruction: "ask permission from the furniture"),
    Gesture.new(name: "pencil parade", notes: %w[C4 D4 E4 G4], instrument: :percussion, density: 4, duration: 4, instruction: "march diagonally across the unfinished page"),
    Gesture.new(name: "stapler heartbeat", notes: %w[C4 C4 E4 C4], instrument: :percussion, density: 2, duration: 4, instruction: "keep practical time for impractical music"),
    Gesture.new(name: "drawer rhythm", notes: %w[G4 C4 G4 D4], instrument: :percussion, density: 3, duration: 3, instruction: "open on the beat and close slightly late"),
    Gesture.new(name: "receipt flutter", notes: %w[E4 D4 E4 C4], instrument: :percussion, density: 4, duration: 3, instruction: "count a purchase that cannot be returned"),
    Gesture.new(name: "keyboard rain", notes: %w[C4 E4 D4 G4 A4], instrument: :percussion, density: 5, duration: 4, instruction: "let each letter land on a different surface"),
    Gesture.new(name: "mug and saucer", notes: %w[C4 G4 C4 E4], instrument: :percussion, density: 2, duration: 5, instruction: "alternate porcelain certainty with tabletop doubt"),
    Gesture.new(name: "tiny machinery", notes: %w[D4 E4 D4 C4 G4], instrument: :percussion, density: 4, duration: 5, instruction: "operate efficiently toward no measurable outcome"),
    Gesture.new(name: "cursor duet", notes: %w[C4 E4 G4 E5], instrument: :ensemble, density: 2, duration: 6, instruction: "follow the hand but occasionally misunderstand it"),
    Gesture.new(name: "accidental sunrise", notes: %w[C4 D4 E4 G4 A4 C5], instrument: :ensemble, density: 3, duration: 8, instruction: "brighten before anyone has requested morning"),
    Gesture.new(name: "meeting of objects", notes: %w[E4 C5 A4 D5 G4], instrument: :ensemble, density: 3, duration: 7, instruction: "give every item one vote and one sustained tone"),
    Gesture.new(name: "room tone with opinions", notes: %w[C4 G4 D5 E4], instrument: :ensemble, density: 1, duration: 9, instruction: "remain ambient while disagreeing gently"),
    Gesture.new(name: "misplaced overture", notes: %w[A4 D4 E5 C4 G4], instrument: :ensemble, density: 4, duration: 6, instruction: "begin the piece in the place usually reserved for ending"),
    Gesture.new(name: "friendly collision", notes: %w[C5 D4 A4 E5], instrument: :ensemble, density: 4, duration: 4, instruction: "meet at speed and exchange apologies in harmony"),
    Gesture.new(name: "open tab chorale", notes: %w[C4 E4 G4 C5 E5], instrument: :ensemble, density: 2, duration: 10, instruction: "allow every unfinished thought to hold one note"),
    Gesture.new(name: "excellent mistake", notes: %w[D4 A4 E4 C5 G4 E5], instrument: :ensemble, density: 5, duration: 5, instruction: "repeat the error until it becomes orchestration")
  ].freeze

  # Room presets describe how one gesture should behave in different imaginary
  # acoustic spaces. They are consumed by score exporters and rehearsal tools.
  ROOMS = {
    reading_room: { decay: 0.7, diffusion: 0.22, brightness: 0.48, width: 0.64,
                    instruction: "keep the sound close enough to annotate" },
    glass_hall: { decay: 2.8, diffusion: 0.72, brightness: 0.92, width: 0.96,
                  instruction: "let reflections become additional players" },
    paper_office: { decay: 0.42, diffusion: 0.16, brightness: 0.38, width: 0.52,
                    instruction: "absorb every note except its administrative purpose" },
    long_corridor: { decay: 3.4, diffusion: 0.44, brightness: 0.58, width: 0.38,
                     instruction: "send each phrase toward an unseen doorway" },
    open_window: { decay: 1.7, diffusion: 0.35, brightness: 0.86, width: 1.0,
                   instruction: "allow outside air to edit the ending" },
    velvet_stage: { decay: 1.2, diffusion: 0.81, brightness: 0.29, width: 0.78,
                    instruction: "round every entrance and soften each exit" },
    tiny_lift: { decay: 0.31, diffusion: 0.12, brightness: 0.66, width: 0.25,
                 instruction: "share limited space without reducing ambition" },
    empty_cafe: { decay: 1.9, diffusion: 0.55, brightness: 0.57, width: 0.88,
                  instruction: "leave one table between each harmony" },
    stairwell: { decay: 4.2, diffusion: 0.31, brightness: 0.74, width: 0.46,
                 instruction: "let the bass remain below while melody climbs" },
    archive: { decay: 0.88, diffusion: 0.69, brightness: 0.33, width: 0.71,
               instruction: "file the resonance under something almost remembered" },
    rooftop: { decay: 0.24, diffusion: 0.08, brightness: 1.0, width: 1.0,
               instruction: "play into distance without waiting for a return" },
    imaginary_ballroom: { decay: 5.1, diffusion: 0.91, brightness: 0.72, width: 1.0,
                          instruction: "make space for dancers who have not arrived" }
  }.freeze

  TRANSITIONS = [
    { from: :glass, to: :strings, method: :shared_note, overlap: 2,
      cue: "the final bell becomes the first strand" },
    { from: :strings, to: :brass, method: :slow_bloom, overlap: 3,
      cue: "warmth gathers weight without getting louder" },
    { from: :brass, to: :percussion, method: :edge_trace, overlap: 1,
      cue: "follow the outline until it becomes a pulse" },
    { from: :percussion, to: :glass, method: :spark_release, overlap: 1,
      cue: "the last knock opens a bright small window" },
    { from: :glass, to: :brass, method: :octave_fall, overlap: 2,
      cue: "drop the glint one octave and give it velvet" },
    { from: :brass, to: :strings, method: :unison_unfold, overlap: 4,
      cue: "one round note separates into several threads" },
    { from: :strings, to: :percussion, method: :pluck_residue, overlap: 2,
      cue: "keep only the point where each line was touched" },
    { from: :percussion, to: :brass, method: :pulse_inflate, overlap: 2,
      cue: "fill the rhythm with air until it can sing" },
    { from: :ensemble, to: :glass, method: :lights_remain, overlap: 3,
      cue: "dismiss the room but leave its brightest edges" },
    { from: :ensemble, to: :strings, method: :floor_remains, overlap: 4,
      cue: "remove every object except the horizontal line" },
    { from: :ensemble, to: :brass, method: :curtain_call, overlap: 2,
      cue: "gather the accident into one generous bow" },
    { from: :ensemble, to: :percussion, method: :machinery_remains, overlap: 1,
      cue: "after the music leaves, let its useful mechanism continue" }
  ].freeze

  ORCHESTRATION = {
    glass: { waveform: :sine, partials: [2.0, 3.01], gain: [0.09, 0.035],
             filter: 6_800, gesture_sources: %i[cursor hover drift] },
    strings: { waveform: :triangle, partials: [1.0, 0.5], gain: [0.13, 0.028],
               filter: 1_800, gesture_sources: %i[click drag release] },
    brass: { waveform: :sawtooth, partials: [1.0, 1.005], gain: [0.08, 0.025],
             filter: 1_200, gesture_sources: %i[keyboard button return] },
    percussion: { waveform: :noise, partials: [0.5, 8.0], gain: [0.16, 0.055],
                  filter: 2_800, gesture_sources: %i[clock collision threshold] }
  }.freeze

  PROGRAM_NOTES = [
    "Begin only after a visitor has made one deliberate click.",
    "Cursor speed changes density, never merely volume.",
    "A repeated mistake becomes a motif on its third appearance.",
    "Silence is an active section and may enter without warning.",
    "The percussion section should sound tactile rather than aggressive.",
    "When Safari suspends the hall, resume from the visitor's next gesture.",
    "No microphone, recording, upload, or stored performance is required.",
    "Every instrument must remain audible at an ordinary laptop volume.",
    "Do not quantize a cursor gesture until it loses its human hesitation.",
    "A new movement changes the framing, not the visitor's learned controls.",
    "The score archive describes interaction without pretending to be notation.",
    "End when the tab closes; an accidental orchestra should not overstay."
  ].freeze

  class Score
    attr_reader :movement, :tempo, :events

    def initialize(seed: Random.new_seed, movement: 0, tempo: 84)
      @random = Random.new(seed)
      @movement = movement % MOVEMENTS.length
      @tempo = tempo.clamp(52, 148)
      @events = []
      @tick = 0
    end

    def accident(source:, x: 0.5, y: 0.5, speed: 0.25)
      family = case source.to_sym
               when :cursor then :glass
               when :click then :strings
               when :keyboard then :brass
               when :clock then :percussion
               else :ensemble
               end
      candidates = GESTURES.select { |gesture| [family, :ensemble].include?(gesture.instrument) }
      gesture = weighted_pick(candidates, density_target: 1 + (speed * 4).round)
      velocity = (0.28 + speed * 0.65).clamp(0.2, 0.95)
      event = Event.new(tick: @tick, gesture: gesture, velocity: velocity.round(3), pan: (x * 2 - 1).clamp(-1, 1).round(3), source: source.to_sym)
      @events << event
      @tick += [(60.0 / tempo) * gesture.duration, 0.125].max
      event
    end

    def next_movement!
      @movement = (@movement + 1) % MOVEMENTS.length
      @tick = 0
      self
    end

    def title
      "Movement #{roman(@movement + 1)} / #{MOVEMENTS.fetch(@movement)}"
    end

    def program
      @events.map.with_index(1) do |event, index|
        format("%03d  %-18s %-22s %s", index, event.source.to_s.upcase, event.gesture.name.upcase, event.gesture.instruction)
      end
    end

    def to_h
      { title: title, tempo: tempo, events: @events.map { |event| serialize(event) } }
    end

    private

    def weighted_pick(gestures, density_target:)
      weighted = gestures.flat_map do |gesture|
        distance = (gesture.density - density_target).abs
        [gesture] * [5 - distance, 1].max
      end
      weighted.fetch(@random.rand(weighted.length))
    end

    def serialize(event)
      { tick: event.tick.round(3), source: event.source, gesture: event.gesture.name,
        instrument: event.gesture.instrument, notes: event.gesture.notes,
        velocity: event.velocity, pan: event.pan, instruction: event.gesture.instruction }
    end

    def roman(number)
      %w[0 I II III IV V VI].fetch(number)
    end
  end

  class Conductor
    attr_reader :score

    def initialize(**options)
      @score = Score.new(**options)
      @sections = { glass: true, strings: true, brass: true, percussion: true }
    end

    def invite(section)
      @sections.fetch(section.to_sym)
      @sections[section.to_sym] = true
    end

    def dismiss(section)
      @sections.fetch(section.to_sym)
      @sections[section.to_sym] = false
    end

    def active?(section)
      @sections.fetch(section.to_sym)
    end

    def gesture(source, **position)
      event = score.accident(source: source, **position)
      return event if event.gesture.instrument == :ensemble
      active?(event.gesture.instrument) ? event : gesture(:ensemble, **position)
    end
  end
end

if $PROGRAM_NAME == __FILE__
  conductor = AccidentalOrchestra::Conductor.new(seed: ARGV.fetch(0, 2026).to_i)
  sources = %i[cursor click keyboard clock ensemble]
  16.times do |index|
    conductor.gesture(sources.fetch(index % sources.length), x: (index % 8) / 7.0,
                      y: ((index * 3) % 8) / 7.0, speed: (index % 5) / 4.0)
  end
  puts conductor.score.title
  puts conductor.score.program
end
