extends Node

@onready var midi_player = $"../MidiPlayer"

var guitar_channel := 0

var chords = {
	"C": [60, 64, 67],
	"G": [55, 59, 62],
	"D": [62, 66, 69],
	"Em": [52, 55, 59],
	"Am": [57, 60, 64],
	"E": [52, 56, 59],
	"A": [57, 61, 64],
	"F": [53, 57, 60]
}

func _ready():
	print("AudioManager ready")
	print("MidiPlayer found:", midi_player)

	change_instrument(guitar_channel, 25)

func change_instrument(channel: int, instrument: int):
	var midi_event = InputEventMIDI.new()
	midi_event.channel = channel
	midi_event.message = MIDI_MESSAGE_PROGRAM_CHANGE
	midi_event.instrument = instrument
	midi_player.receive_raw_midi_message(midi_event)

func play_note(note: int, duration: float, channel: int):
	note = note % 127

	var m = InputEventMIDI.new()
	m.message = MIDI_MESSAGE_NOTE_ON
	m.pitch = note
	m.velocity = 100
	m.channel = channel
	midi_player.receive_raw_midi_message(m)

	await get_tree().create_timer(duration).timeout

	m = InputEventMIDI.new()
	m.message = MIDI_MESSAGE_NOTE_OFF
	m.pitch = note
	m.velocity = 100
	m.channel = channel
	midi_player.receive_raw_midi_message(m)

func play_chord(chord_name: String, direction := "down"):
	if not chords.has(chord_name):
		print("Unknown chord:", chord_name)
		return

	print("AudioManager playing chord:", chord_name, direction)

	var notes = chords[chord_name]
	await play_strum(notes, direction)

func play_strum(notes: Array, direction: String):
	var strum_delay := 0.1
	var play_notes = notes.duplicate()

	if direction == "up":
		play_notes.reverse()

	for note in play_notes:
		play_note(note, 0.6, guitar_channel)
		await get_tree().create_timer(strum_delay).timeout
