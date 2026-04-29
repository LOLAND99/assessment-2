extends PanelContainer

signal chord_selected(chord_name)

@onready var chord_name_label = $ChordNameLabel

@export var chord_name := "Am"

func _ready():
	update_display()
	gui_input.connect(_on_gui_input)

func setup(new_chord_name: String):
	chord_name = new_chord_name
	update_display()

func update_display():
	if chord_name_label:
		chord_name_label.text = chord_name

func _on_gui_input(event):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			chord_selected.emit(chord_name)
