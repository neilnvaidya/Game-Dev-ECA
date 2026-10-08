extends Control

# ============================================
#  RETURN VALUES - the test runner
#  Calls each function in my_functions.gd with
#  test inputs and shows what came back.
#  Students never edit this file.
# ============================================

const TESTS := [
	{ "fn": "double", "args": [4], "expected": 8 },
	{ "fn": "double", "args": [0], "expected": 0 },
	{ "fn": "double", "args": [-3], "expected": -6 },
	{ "fn": "add", "args": [2, 3], "expected": 5 },
	{ "fn": "add", "args": [10, -4], "expected": 6 },
	{ "fn": "is_big", "args": [150], "expected": true },
	{ "fn": "is_big", "args": [100], "expected": false },
	{ "fn": "is_big", "args": [3], "expected": false },
	{ "fn": "greet", "args": ["Amy"], "expected": "Hello, Amy!" },
	{ "fn": "bigger", "args": [3, 9], "expected": 9 },
	{ "fn": "bigger", "args": [12, 5], "expected": 12 },
	{ "fn": "bigger", "args": [7, 7], "expected": 7 },
	{ "fn": "random_spot", "args": [], "expected": null },   # checked specially: 20 calls, type and range
	# Bonus rows: optional. Grey until the function returns something, then marked like the rest.
	{ "fn": "is_even", "args": [4], "expected": true, "bonus": true },
	{ "fn": "is_even", "args": [7], "expected": false, "bonus": true },
	{ "fn": "sign_of", "args": [5], "expected": "+", "bonus": true },
	{ "fn": "sign_of", "args": [-2], "expected": "-", "bonus": true },
	{ "fn": "sign_of", "args": [0], "expected": "0", "bonus": true },
]
const RANDOM_CALLS := 20
const RANDOM_X := Vector2i(40, 980)
const RANDOM_Y := Vector2i(120, 480)

const COLOUR_PASS := Color(0.45, 0.9, 0.5)
const COLOUR_FAIL := Color(1, 0.45, 0.45)
const COLOUR_MISSING := Color(0.55, 0.55, 0.6)
const COLOUR_TEXT := Color(0.92, 0.92, 0.95)

const MSG_MISSING := "not defined"
const MSG_BONUS := "bonus - optional"
const MSG_NOTHING := "returned nothing - did you print instead of return?"

var passed := 0
var rows: Array[Dictionary] = []      # one per test: fn, args_text, expected_text, returned_text, verdict, colour


func _ready():
	run_tests()


func _unhandled_input(event: InputEvent):
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")
	elif event.is_action_pressed("ui_accept"):
		run_tests()


func _on_run_button_pressed():
	run_tests()


# ---------- running ----------

func run_tests():
	rows.clear()
	passed = 0
	var core_total := 0
	var core_passed := 0
	var bonus_total := 0
	var bonus_passed := 0
	for test in TESTS:
		var row: Dictionary
		if test["fn"] == "random_spot":
			row = check_random_spot()
		else:
			row = check(test["fn"], test["args"], test["expected"], test.get("bonus", false))
		rows.append(row)
		var ok: bool = row["colour"] == COLOUR_PASS
		if test.get("bonus", false):
			bonus_total += 1
			bonus_passed += 1 if ok else 0
		else:
			core_total += 1
			core_passed += 1 if ok else 0
	fill_table()
	$Summary.text = "%d of %d passed  ·  bonus %d of %d" % [core_passed, core_total, bonus_passed, bonus_total]
	$Summary.add_theme_color_override("font_color", COLOUR_PASS if core_passed == core_total else COLOUR_TEXT)
	animate_rows()


func check(fn: String, args: Array, expected, bonus: bool = false) -> Dictionary:
	var row := {
		"fn": ("★ " if bonus else "") + fn + "(" + arg_list(args) + ")",
		"expected": show_value(expected),
		"returned": "",
		"verdict": "",
		"colour": COLOUR_FAIL,
	}
	if not $MyFunctions.has_method(fn):
		row["returned"] = "-"
		row["verdict"] = MSG_BONUS if bonus else MSG_MISSING
		row["colour"] = COLOUR_MISSING
		return row
	var returned = $MyFunctions.callv(fn, args)
	if returned == null and bonus:
		row["returned"] = "-"
		row["verdict"] = MSG_BONUS
		row["colour"] = COLOUR_MISSING
	elif returned == null:
		row["returned"] = "nothing"
		row["verdict"] = MSG_NOTHING
	elif typeof(returned) != typeof(expected):
		row["returned"] = show_value(returned)
		row["verdict"] = "wrong type: a %s, not %s" % [type_name(returned), type_name(expected)]
	elif returned == expected:
		row["returned"] = show_value(returned)
		row["verdict"] = "correct"
		row["colour"] = COLOUR_PASS
		passed += 1
	else:
		row["returned"] = show_value(returned)
		row["verdict"] = "wrong"
	return row


# random_spot() has no single right answer, so we call it 20 times
# and check every answer is a Vector2 inside the screen.
func check_random_spot() -> Dictionary:
	var row := {
		"fn": "random_spot()",
		"expected": "a Vector2 on screen",
		"returned": "",
		"verdict": "",
		"colour": COLOUR_FAIL,
	}
	if not $MyFunctions.has_method("random_spot"):
		row["returned"] = "-"
		row["verdict"] = MSG_MISSING
		row["colour"] = COLOUR_MISSING
		return row
	var seen := {}
	for i in range(RANDOM_CALLS):
		var spot = $MyFunctions.callv("random_spot", [])
		if spot == null:
			row["returned"] = "nothing"
			row["verdict"] = MSG_NOTHING
			return row
		if not (spot is Vector2):
			row["returned"] = show_value(spot)
			row["verdict"] = "wrong type: a %s, not Vector2" % type_name(spot)
			return row
		if spot.x < RANDOM_X.x or spot.x > RANDOM_X.y or spot.y < RANDOM_Y.x or spot.y > RANDOM_Y.y:
			row["returned"] = show_value(spot)
			row["verdict"] = "off the screen (x %d-%d, y %d-%d)" % [RANDOM_X.x, RANDOM_X.y, RANDOM_Y.x, RANDOM_Y.y]
			return row
		seen[spot] = true
		if i == 0:
			row["returned"] = show_value(spot) + " ..."
	if seen.size() == 1:
		row["verdict"] = "the same spot every time - not random"
		return row
	row["verdict"] = "correct (%d different spots)" % seen.size()
	row["colour"] = COLOUR_PASS
	passed += 1
	return row


# ---------- the table ----------

func fill_table():
	var table := $Table
	# keep the 5 header cells, remove the old rows
	while table.get_child_count() > 5:
		var old := table.get_child(table.get_child_count() - 1)
		table.remove_child(old)
		old.free()
	for row in rows:
		add_cell(row["fn"], COLOUR_TEXT)
		add_cell(row["expected"], COLOUR_TEXT)
		add_cell(row["returned"], row["colour"])
		add_cell(row["verdict"], row["colour"])
		add_cell("PASS" if row["colour"] == COLOUR_PASS else ("-" if row["colour"] == COLOUR_MISSING else "FAIL"), row["colour"])


func add_cell(text: String, colour: Color):
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 15)
	label.add_theme_color_override("font_color", colour)
	label.clip_text = true
	label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	$Table.add_child(label)


# ---------- the diagram ----------
# input -> [ function ] -> return value, one row at a time.

func animate_rows():
	var tween := create_tween()
	for i in range(rows.size()):
		tween.tween_callback(show_diagram_row.bind(i))
		tween.tween_property($Diagram/Token, "position", $Diagram/FunctionBox.position + Vector2(20, 30), 0.2)
		tween.tween_property($Diagram/Token, "position", $Diagram/ReturnBox.position + Vector2(20, 30), 0.2)
	tween.tween_callback(func(): $Diagram/Token.position = $Diagram/InputBox.position + Vector2(20, 30))


func show_diagram_row(i: int):
	var row := rows[i]
	var call: String = row["fn"].trim_prefix("★ ")
	var open: int = call.find("(")
	$Diagram/InputBox/Text.text = call.substr(open + 1, call.length() - open - 2)
	$Diagram/FunctionBox/Text.text = call.substr(0, open) + "( )"
	$Diagram/ReturnBox/Text.text = row["returned"]
	$Diagram/ReturnBox/Text.add_theme_color_override("font_color", row["colour"])
	$Diagram/Token.position = $Diagram/InputBox.position + Vector2(20, 30)
	$Diagram/Token.color = row["colour"]


# ---------- helpers ----------

func arg_list(args: Array) -> String:
	var parts := []
	for a in args:
		parts.append(show_value(a))
	return ", ".join(parts)


func show_value(value) -> String:
	if value is String:
		return '"' + value + '"'
	if value is Vector2:
		return "(%d, %d)" % [value.x, value.y]
	return str(value)


func type_name(value) -> String:
	match typeof(value):
		TYPE_INT:
			return "int"
		TYPE_FLOAT:
			return "float"
		TYPE_STRING:
			return "String"
		TYPE_BOOL:
			return "bool"
		TYPE_VECTOR2:
			return "Vector2"
	return type_string(typeof(value))
