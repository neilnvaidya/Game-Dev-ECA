# Code Blocks Demo - teacher projector tool.
# Draws a small robot program as coloured nested boxes (func = box, if = box
# inside it) and steps through the order the lines run.
# Keys: SPACE / Right = next, Left = back, R = restart, B = blocks on/off, 1-6 = example.
# Everything is hard-coded below: the code text and a precomputed list of steps.
extends Control

@export var code_font: Font

const FONT_SIZE = 24
const LINE_HEIGHT = 42
const INDENT = 40          # one tab = one indent step = one box inset
const CODE_LEFT = 64       # left edge of the outer box (arrow sits in the margin)
const CODE_RIGHT = 748
const CODE_TOP = 84
const TEXT_PAD = 14        # gap between a box edge and its text
const RIGHT_INSET = 14     # inner boxes also step in on the right
const BOTTOM_INSET = 6     # ...and at the bottom, so the outer edge stays visible

const FUNC_COLOURS = [
	Color(0.27, 0.52, 0.96),   # blue   - run()
	Color(0.24, 0.72, 0.40),   # green  - next function
	Color(0.62, 0.42, 0.92),   # purple
	Color(0.95, 0.56, 0.20),   # orange
]
const IF_COLOUR = Color(0.93, 0.70, 0.12)  # amber
const TEXT_COLOUR = Color(1, 1, 1)
const SKIPPED_COLOUR = Color(1, 1, 1, 0.28)
const ARROW_COLOUR = Color(1, 0.92, 0.25)
const CALLER_COLOUR = Color(1, 1, 1, 0.45)


# A step: which line the arrow is on (-1 = no arrow), what the panel says,
# the run() line that called us (-1 = none) and lines that just got skipped.
func s(line, caption, caller = -1, skipped = []):
	return {"line": line, "caption": caption, "caller": caller, "skipped": skipped}


var examples = [
	{
		"name": "Top to bottom",
		"code": [
			"func run():",
			"\tforward()",
			"\tforward()",
			"\tturn_right()",
			"\tforward()",
		],
		"steps": [
			s(0, "run() starts"),
			s(1, "forward() — robot moves"),
			s(2, "forward() — robot moves again"),
			s(3, "turn_right() — robot turns right"),
			s(4, "forward() — robot moves"),
			s(-1, "run() ends — no more lines in its box"),
		],
	},
	{
		"name": "Make a function, use it twice",
		"code": [
			"func run():",
			"\tstep_up()",
			"\tstep_up()",
			"",
			"",
			"func step_up():",
			"\tturn_left()",
			"\tforward()",
			"\tturn_right()",
			"\tforward()",
		],
		"steps": [
			s(0, "run() starts"),
			s(1, "step_up() — jump into step_up"),
			s(5, "step_up() starts", 1),
			s(6, "turn_left() — robot turns left", 1),
			s(7, "forward() — robot moves up", 1),
			s(8, "turn_right() — robot turns right", 1),
			s(9, "forward() — robot moves", 1),
			s(1, "end of step_up's box — back to run()"),
			s(2, "step_up() again — jump into step_up"),
			s(5, "step_up() starts again", 2),
			s(6, "turn_left()", 2),
			s(7, "forward()", 2),
			s(8, "turn_right()", 2),
			s(9, "forward()", 2),
			s(2, "end of step_up's box — back to run()"),
			s(-1, "run() ends — two steps climbed!"),
		],
	},
	{
		"name": "If — the answer is yes",
		"code": [
			"func run():",
			"\tforward()",
			"\tif is_wall_ahead():",
			"\t\tturn_left()",
			"\tforward()",
		],
		"steps": [
			s(0, "run() starts"),
			s(1, "forward() — robot moves"),
			s(2, "is_wall_ahead()? yes — go inside the if"),
			s(3, "turn_left() — turn away from the wall"),
			s(4, "forward() — out of the if box, carry on"),
			s(-1, "run() ends"),
		],
	},
	{
		"name": "If — the answer is no",
		"code": [
			"func run():",
			"\tforward()",
			"\tif is_wall_ahead():",
			"\t\tturn_left()",
			"\tforward()",
		],
		"steps": [
			s(0, "run() starts"),
			s(1, "forward() — robot moves"),
			s(2, "is_wall_ahead()? no — skip the if"),
			s(4, "turn_left() was skipped — carry on with forward()", -1, [3]),
			s(-1, "run() ends"),
		],
	},
	{
		"name": "If inside a function, used twice",
		"code": [
			"func run():",
			"\tcareful_step()",
			"\tcareful_step()",
			"",
			"",
			"func careful_step():",
			"\tif is_wall_ahead():",
			"\t\tturn_left()",
			"\tforward()",
		],
		"steps": [
			s(0, "run() starts"),
			s(1, "careful_step() — jump into careful_step"),
			s(5, "careful_step() starts", 1),
			s(6, "is_wall_ahead()? no — skip the if", 1),
			s(8, "forward() — robot moves", 1, [7]),
			s(1, "end of careful_step's box — back to run()"),
			s(2, "careful_step() again — jump in"),
			s(5, "careful_step() starts again", 2),
			s(6, "is_wall_ahead()? yes — go inside the if", 2),
			s(7, "turn_left() — turn away from the wall", 2),
			s(8, "forward() — robot moves", 2),
			s(2, "end of careful_step's box — back to run()"),
			s(-1, "run() ends — same code, different answer each time"),
		],
	},
	{
		"name": "Indent mistake",
		"code": [
			"func run():",
			"\tforward()",
			"\tif is_wall_ahead():",
			"\t\tturn_left()",
			"\t\tforward()",
		],
		"steps": [
			s(0, "run() starts"),
			s(1, "forward() — robot moves"),
			s(2, "is_wall_ahead()? no — skip the if"),
			s(-1, "skip EVERYTHING in the if box: turn_left() and forward()", -1, [3, 4]),
			s(-1, "run() ends — forward() moved inside the if box, so now it only runs when there's a wall"),
		],
	},
]

var example_index = 0
var step_index = 0
var show_blocks = true
var boxes = []   # computed from the code text, see build_boxes()


func _ready():
	set_example(0)


func _unhandled_input(event):
	if not (event is InputEventKey) or not event.pressed or event.echo:
		return
	match event.physical_keycode:
		KEY_SPACE, KEY_RIGHT:
			set_step(step_index + 1)
		KEY_LEFT:
			set_step(step_index - 1)
		KEY_R:
			set_step(0)
		KEY_B:
			show_blocks = not show_blocks
			queue_redraw()
		KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6:
			set_example(event.physical_keycode - KEY_1)
		KEY_KP_1, KEY_KP_2, KEY_KP_3, KEY_KP_4, KEY_KP_5, KEY_KP_6:
			set_example(event.physical_keycode - KEY_KP_1)


func set_example(index):
	example_index = clamp(index, 0, examples.size() - 1)
	var example = examples[example_index]
	$Title.text = str(example_index + 1) + ".  " + example.name
	boxes = build_boxes(example.code)
	set_step(0)


func set_step(index):
	var steps = examples[example_index].steps
	step_index = clamp(index, 0, steps.size() - 1)
	# The panel: every caption so far, the newest one bright.
	var text = ""
	for i in range(step_index + 1):
		if i == step_index:
			text += "[color=#ffeb40]▶ " + steps[i].caption + "[/color]\n"
		else:
			text += "[color=#ffffff99]" + steps[i].caption + "[/color]\n"
	$Panel/Log.text = text
	queue_redraw()


# ---------- turning code text into boxes ----------

func indent_of(line):
	var count = 0
	while count < line.length() and line[count] == "\t":
		count += 1
	return count


# Finds the last line of the block that starts at `start`: every following
# line indented deeper belongs to it. Blank lines at the end are left out.
func block_end(code, start):
	var depth = indent_of(code[start])
	var last = start
	for i in range(start + 1, code.size()):
		if code[i].strip_edges() == "":
			continue
		if indent_of(code[i]) <= depth:
			break
		last = i
	return last


# One box per `func`, `if`, `elif` or `else` line. Outer boxes come first in
# the list, so drawing in order puts inner boxes on top.
func build_boxes(code):
	var result = []
	var func_count = 0
	for i in code.size():
		var text = code[i].strip_edges()
		var colour = null
		if text.begins_with("func "):
			colour = FUNC_COLOURS[func_count % FUNC_COLOURS.size()]
			func_count += 1
		elif text.begins_with("if ") or text.begins_with("elif ") or text == "else:":
			colour = IF_COLOUR
		if colour != null:
			result.append({"first": i, "last": block_end(code, i), "depth": indent_of(code[i]), "colour": colour})
	result.sort_custom(func(a, b): return a.depth < b.depth)
	return result


# ---------- which lines are grey right now ----------

# A line is grey if a step up to now skipped it and it has not run since.
func skipped_lines():
	var steps = examples[example_index].steps
	var grey = {}
	for i in range(step_index + 1):
		grey.erase(steps[i].line)
		for line in steps[i].skipped:
			grey[line] = true
	return grey


# ---------- drawing ----------

func row_top(line):
	return CODE_TOP + line * LINE_HEIGHT


func box_rect(box):
	var left = CODE_LEFT + box.depth * INDENT
	var right = CODE_RIGHT - box.depth * RIGHT_INSET
	var top = row_top(box.first)
	var bottom = row_top(box.last + 1) - box.depth * BOTTOM_INSET
	return Rect2(left, top, right - left, bottom - top)


func line_rect(line):
	return Rect2(CODE_LEFT - 4, row_top(line), CODE_RIGHT - CODE_LEFT + 8, LINE_HEIGHT)


func _draw():
	var example = examples[example_index]
	var step = example.steps[step_index]
	var grey = skipped_lines()

	if show_blocks:
		for box in boxes:
			var whole = box_rect(box)
			var header = Rect2(whole.position, Vector2(whole.size.x, LINE_HEIGHT))
			draw_rect(whole, Color(box.colour, 0.22))           # light body tint
			draw_rect(header, Color(box.colour, 0.85))          # strong header band
			draw_rect(whole, Color(box.colour, 0.95), false, 2.0)  # edge

	# Where we will come back to: a faint outline and a hook in the margin.
	if step.caller >= 0:
		draw_rect(line_rect(step.caller), CALLER_COLOUR, false, 2.0)
		draw_text_at("↳", Vector2(CODE_LEFT - 48, row_top(step.caller)), CALLER_COLOUR, 34)

	# The code itself.
	for i in example.code.size():
		var line = example.code[i]
		var x = CODE_LEFT + TEXT_PAD + indent_of(line) * INDENT
		var colour = SKIPPED_COLOUR if grey.has(i) else TEXT_COLOUR
		draw_text_at(line.strip_edges(), Vector2(x, row_top(i)), colour)

	# The current line: bright outline and arrow.
	if step.line >= 0:
		draw_rect(line_rect(step.line), ARROW_COLOUR, false, 4.0)
		draw_text_at("▶", Vector2(CODE_LEFT - 48, row_top(step.line)), ARROW_COLOUR, 34)


# Draws text vertically centred in the row whose top-left is `pos`.
func draw_text_at(text, pos, colour, size = FONT_SIZE):
	var ascent = code_font.get_ascent(size)
	var descent = code_font.get_descent(size)
	var baseline = pos.y + (LINE_HEIGHT + ascent - descent) / 2.0
	draw_string(code_font, Vector2(pos.x, baseline), text, HORIZONTAL_ALIGNMENT_LEFT, -1, size, colour)
