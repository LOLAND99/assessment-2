extends Node2D

var current_chord := ""

var width := 260
var height := 180

var string_count := 6
var fret_count := 5

# 数据格式：
# [string_index, fret_index]
# string_index: 0 = 第1弦（最上面）, 5 = 第6弦（最下面）
# fret_index: 1 = 第1品, 2 = 第2品, 3 = 第3品
var chord_shapes = {
	"C": [
		[1, 1],
		[3, 2],
		[4, 3]
	],
	"G": [
		[0, 3],
		[1, 3],
		[4, 2],
		[5, 3]
	],
	"D": [
		[0, 2],
		[1, 3],
		[2, 2]
	],
	"Em": [
		[3, 2],
		[4, 2]
	],
	"Am": [
		[1, 1],
		[2, 2],
		[3, 2]
	],
	"E": [
		[2, 1],
		[3, 2],
		[4, 2]
	],
	"A": [
		[1, 2],
		[2, 2],
		[3, 2]
	],
	"F": [
		[0, 1],
		[1, 1],
		[2, 2],
		[3, 3],
		[4, 3],
		[5, 1]
	]
}

func show_chord(chord_name: String):
	current_chord = chord_name
	queue_redraw()

func clear_chord():
	current_chord = ""
	queue_redraw()

func _draw():
	_draw_grid()

	if current_chord != "":
		_draw_chord_points(current_chord)

func _draw_grid():
	var line_color = Color(0.8, 0.8, 0.8)
	var border_color = Color(1, 1, 1)

	# 6 条横线 = 6 根弦
	for i in range(string_count):
		var y = i * (height / float(string_count - 1))
		draw_line(Vector2(0, y), Vector2(width, y), line_color, 2)

	# 竖线 = 品位线
	for f in range(fret_count + 1):
		var x = f * (width / float(fret_count))
		draw_line(Vector2(x, 0), Vector2(x, height), border_color, 2)

func _draw_chord_points(chord_name: String):
	if not chord_shapes.has(chord_name):
		return

	var points = chord_shapes[chord_name]
	var fret_width = width / float(fret_count)
	var string_gap = height / float(string_count - 1)

	for point in points:
		var string_index = point[0]
		var fret_index = point[1]

		var x = fret_index * fret_width - fret_width * 0.5
		var y = string_index * string_gap

		draw_circle(Vector2(x, y), 11, Color(1.0, 0.8, 0.2))
