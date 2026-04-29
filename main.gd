extends Control

@onready var bpm_label = $HeaderBar/BpmLabel
@onready var bpm_slider = $HeaderBar/BpmSlider
@onready var sequencer_manager = $SequencerManager
@onready var timeline_slots = $SequencerPanel/TimelineSlots
@onready var chord_library_panel = $ChordLibraryPanel
@onready var audio_manager = $AudioManager
@onready var instrument_option = $HeaderBar/InstrumentOption
@onready var guitar_visualizer = $GuitarVisualizer

var bpm := 120

func _ready():
	print("Scene Ready")

	bpm_slider.value = bpm
	bpm_label.text = "BPM: " + str(bpm)

	sequencer_manager.set_bpm(bpm)
	sequencer_manager.step_changed.connect(_on_step_changed)

	instrument_option.clear()
	instrument_option.add_item("Guitar")
	instrument_option.add_item("Piano")
	instrument_option.add_item("Violin")
	instrument_option.select(0)
	instrument_option.item_selected.connect(_on_instrument_changed)

	for chord_block in chord_library_panel.get_children():
		chord_block.chord_selected.connect(_on_chord_selected)

	for slot in timeline_slots.get_children():
		var option = slot.get_node("VBoxContainer/DirectionOption")
		option.clear()
		option.add_item("Down")
		option.add_item("Up")
		option.select(0)

	for slot in timeline_slots.get_children():
		slot.gui_input.connect(_on_slot_clicked.bind(slot))

func _on_play_button_pressed():
	sequencer_manager.start()

func _on_stop_button_pressed():
	sequencer_manager.stop()
	_clear_slot_highlights()
	_clear_timeline()
	guitar_visualizer.clear_chord()

func _on_bpm_slider_value_changed(value):
	bpm = int(value)
	bpm_label.text = "BPM: " + str(bpm)
	sequencer_manager.set_bpm(bpm)

func _on_step_changed(step_index):
	_clear_slot_highlights()

	var slot = timeline_slots.get_child(step_index)
	slot.modulate = Color(1.0, 1.0, 0.4)

	var label = slot.get_node("VBoxContainer/ChordLabel")
	var chord_name = label.text

	if chord_name == "":
		print("Empty slot")
		guitar_visualizer.clear_chord()
	else:
		var option = slot.get_node("VBoxContainer/DirectionOption")
		var direction = option.get_item_text(option.selected).to_lower()

		print("Playing chord:", chord_name, "direction:", direction)
		audio_manager.play_chord(chord_name, direction)
		guitar_visualizer.show_chord(chord_name)

func _clear_slot_highlights():
	for slot in timeline_slots.get_children():
		slot.modulate = Color(1.0, 1.0, 1.0)

func _on_chord_selected(chord_name):
	for i in range(timeline_slots.get_child_count()):
		var slot = timeline_slots.get_child(i)
		var label = slot.get_node("VBoxContainer/ChordLabel")

		if label.text == "":
			label.text = chord_name
			print("Added chord ", chord_name, " to Slot ", i)
			return

	print("Timeline is full")

func _on_slot_clicked(event, slot):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			var label = slot.get_node("VBoxContainer/ChordLabel")

			if label.text != "":
				print("Removed chord from slot")
				label.text = ""

func _clear_timeline():
	for slot in timeline_slots.get_children():
		var label = slot.get_node("VBoxContainer/ChordLabel")
		label.text = ""

	print("Timeline cleared")

func _on_instrument_changed(index):
	match index:
		0:
			audio_manager.change_instrument(0, 25) # Guitar
		1:
			audio_manager.change_instrument(0, 0)  # Piano
		2:
			audio_manager.change_instrument(0, 40) # Violin

	print("Instrument changed:", instrument_option.get_item_text(index))
