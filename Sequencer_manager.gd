extends Node

signal step_changed(step_index)

@onready var timer = $StepTimer

var bpm := 120
var is_playing := false
var step := 0
var total_steps := 8

func start():
	is_playing = true
	step = 0
	_update_timer()
	timer.start()
	print("Sequencer started at BPM:", bpm)

func stop():
	is_playing = false
	timer.stop()
	print("Sequencer stopped")

func set_bpm(new_bpm: int):
	bpm = new_bpm
	_update_timer()
	print("Sequencer BPM set to:", bpm)

func _update_timer():
	var beat_time = 60.0 / bpm
	timer.wait_time = beat_time

func _on_step_timer_timeout():
	if not is_playing:
		return

	print("Step:", step)
	step_changed.emit(step)

	step += 1
	if step >= total_steps:
		step = 0
