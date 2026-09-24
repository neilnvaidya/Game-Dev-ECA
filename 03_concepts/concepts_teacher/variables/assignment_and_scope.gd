extends Node2D

# ============================================
#  ASSIGNMENT AND SCOPE
#  Nothing to edit. Press a key, watch a value.
#  Before you press, say what the value will be.
# ============================================

# Three MEMBER variables. They live at the top of the
# script, so they remember their value between key presses.
var score: int = 0
var player_name: String = "Neil"
var alive: bool = true


# A LOCAL variable lives inside a function.
# It is made new every time the function runs,
# so this prints 1 every single time.
func count_locally():
	var count = 0
	count += 1
	print(count)
	show_output(str(count))     # (just puts the same thing on screen)


# --------------------------------------------
#  Everything below makes the demo work.
# --------------------------------------------

const HISTORY_LENGTH := 8
const BIG_FONT := 64
const SMALL_FONT := 18

var history: Array[String] = []
var last_output := ""


func _ready():
	for label in [$UI/ScorePanel/Value, $UI/NamePanel/Value, $UI/AlivePanel/Value]:
		label.pivot_offset = label.size / 2.0
	refresh_panels()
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
			run_statement("score = 10", func(): score = 10)
		KEY_2, KEY_KP_2:
			run_statement("score += 1", func(): score += 1)
		KEY_3, KEY_KP_3:
			run_statement("score -= 1", func(): score -= 1)
		KEY_4, KEY_KP_4:
			run_statement("score *= 2", func(): score *= 2)
		KEY_5, KEY_KP_5:
			run_statement("score = score + score", func(): score = score + score)
		KEY_0, KEY_KP_0:
			run_statement("score = 0", func(): score = 0)
		KEY_Q:
			run_statement('player_name = "Bob"', func(): player_name = "Bob")
		KEY_W:
			run_statement('player_name += "!"', func(): player_name += "!")
		KEY_E:
			run_statement('player_name = player_name + " " + player_name',
				func(): player_name = player_name + " " + player_name)
		KEY_A:
			run_statement("alive = not alive", func(): alive = not alive)
		KEY_R:
			run_statement("count_locally()", func(): count_locally())
		KEY_P:
			run_statement("print(score)", func():
				print(score)
				show_output(str(score)))


# Runs one statement, then shows what changed.
func run_statement(text: String, statement: Callable):
	var before := snapshot()
	last_output = ""
	statement.call()
	var after := snapshot()

	$UI/Strip/Statement.text = text
	var effect := ""
	for variable_name in before.keys():
		if before[variable_name] != after[variable_name]:
			effect = before[variable_name] + "  ->  " + after[variable_name]
			pulse(variable_name)
	if effect == "" and last_output != "":
		effect = "prints " + last_output
	if effect == "":
		effect = "nothing changed"
	$UI/Strip/Output.text = effect

	refresh_panels()
	add_history(text, effect)


func snapshot() -> Dictionary:
	return {
		"score": show_value(score),
		"player_name": show_value(player_name),
		"alive": show_value(alive),
	}


func show_output(text: String):
	last_output = text


func refresh_panels():
	fit_text($UI/ScorePanel/Value, show_value(score))
	fit_text($UI/NamePanel/Value, show_value(player_name))
	fit_text($UI/AlivePanel/Value, show_value(alive))


# Puts text in a label, shrinking the font until the whole value fits.
func fit_text(label: Label, text: String):
	label.text = text
	var font := label.get_theme_font("font")
	var font_size := BIG_FONT
	while font_size > SMALL_FONT and font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > label.size.x - 8:
		font_size -= 2
	label.add_theme_font_size_override("font_size", font_size)


# Grow the value that just changed, then shrink back over 0.2 s.
func pulse(variable_name: String):
	var label: Label
	match variable_name:
		"score":
			label = $UI/ScorePanel/Value
		"player_name":
			label = $UI/NamePanel/Value
		"alive":
			label = $UI/AlivePanel/Value
	label.scale = Vector2(1.3, 1.3)
	create_tween().tween_property(label, "scale", Vector2.ONE, 0.2)


func add_history(text: String, effect: String):
	history.append(text + "\n    " + effect)
	while history.size() > HISTORY_LENGTH:
		history.pop_front()
	var rows := $UI/History/Rows
	for i in range(HISTORY_LENGTH):
		var row: Label = rows.get_child(i)
		row.text = history[i] if i < history.size() else ""


# Strings get quotes, so you can see "10" is not 10.
func show_value(value) -> String:
	if value is String:
		return '"' + value + '"'
	return str(value)
