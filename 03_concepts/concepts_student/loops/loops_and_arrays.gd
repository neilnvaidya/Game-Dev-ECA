extends Node2D

# ============================================
#  LOOPS AND ARRAYS
#  A loop repeats. An array is a list.
#  Change the three values, press F5.
#  Then press the keys on screen.
# ============================================

var how_many := 5                          # int
var names := ["Amy", "Ben", "Cho"]         # Array
var gap := 60                              # int  (space between the boxes)


# --------------------------------------------
#  Everything below makes the demo work.
# --------------------------------------------

const BOX := 60

var boxes: Array[Node] = []
var name_labels: Array[Node] = []


func _ready():
	draw_everything()
	$UI/Strip/Statement.text = "press a key..."
	$UI/Strip/Output.text = ""


func _unhandled_input(event: InputEvent):
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")
		return
	if not (event is InputEventKey) or not event.pressed or event.echo:
		return
	# physical_keycode ignores Shift, so 1 and ! are the same key.
	match event.physical_keycode:
		KEY_1, KEY_KP_1:
			names.append("Dan")
			ran('names.append("Dan")', "names is now " + str(names))
		KEY_2, KEY_KP_2:
			if names.is_empty():
				ran("names.pop_back()", "names is already empty")
			else:
				var gone = names.pop_back()
				ran("names.pop_back()", '"' + gone + '" came off the end - names is now ' + str(names))
		KEY_3, KEY_KP_3:
			print(names.size())
			ran("print(names.size())", "prints " + str(names.size()))
		KEY_4, KEY_KP_4:
			if names.is_empty():
				ran("print(names[0])", "names is empty - look at the red text in the editor")
				print(names[0])
			else:
				print(names[0])
				ran("print(names[0])", 'prints "' + names[0] + '"  (the first one is number 0)')
		KEY_5, KEY_KP_5:
			ran("print(names[99])", "there is no number 99 - look at the red text in the editor")
			print(names[99])
		KEY_6, KEY_KP_6:
			how_many += 1
			ran("how_many += 1", "how_many is now " + str(how_many) + " - the loop draws one more")


func ran(statement: String, effect: String):
	$UI/Strip/Statement.text = statement
	$UI/Strip/Output.text = effect
	draw_everything()


# ---------- drawing ----------

func draw_everything():
	draw_boxes()
	draw_names()
	$UI/BoxesCode.text = "for i in range(how_many):      # how_many = %d" % how_many
	$UI/NamesCode.text = "for name in names:      # names = %s" % str(names)


# One box for every number in range(how_many): 0, 1, 2, ...
func draw_boxes():
	for box in boxes:
		box.queue_free()
	boxes.clear()
	var x := 40
	var y := 110
	for i in range(how_many):
		if x + BOX > 1112:            # wrap onto a new row when we run out of room
			x = 40
			y += BOX + 16
		var box := ColorRect.new()
		box.position = Vector2(x, y)
		box.size = Vector2(BOX, BOX)
		box.color = Color.from_hsv(float(i) / maxf(how_many, 1.0), 0.55, 0.95)
		add_child(box)
		var number := Label.new()
		number.text = str(i)
		number.size = Vector2(BOX, BOX)
		number.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		number.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		number.add_theme_font_size_override("font_size", 26)
		number.add_theme_color_override("font_color", Color(0.1, 0.1, 0.12))
		box.add_child(number)
		boxes.append(box)
		x += BOX + gap


# One label for every name in the list.
func draw_names():
	for label in name_labels:
		label.queue_free()
	name_labels.clear()
	var y := 372
	var index := 0
	for name in names:
		var label := Label.new()
		label.text = "names[%d]  =  \"%s\"" % [index, name]
		label.position = Vector2(40, y)
		label.add_theme_font_size_override("font_size", 24)
		add_child(label)
		name_labels.append(label)
		y += 34
		index += 1
	if names.is_empty():
		var label := Label.new()
		label.text = "(the list is empty)"
		label.position = Vector2(40, y)
		label.add_theme_font_size_override("font_size", 24)
		label.add_theme_color_override("font_color", Color(1, 1, 1, 0.4))
		add_child(label)
		name_labels.append(label)
