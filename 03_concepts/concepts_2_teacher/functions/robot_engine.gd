class_name RobotEngine
extends Node2D

# ============================================
#  ROBOT ENGINE
#  The robot's brain. robot.gd extends this and
#  holds the functions students call (forward(),
#  turn_left() ...). my_robot.gd, the one file
#  students edit, extends Robot and sits on the
#  root of res://robot.tscn.
#  Students never edit this file.
#
#  A level can have several maps. F5 runs the
#  student's run() once on EVERY map, and shows
#  the maps side by side, replaying together.
#  The level only counts when every map works -
#  so a level with a wall that is sometimes there
#  can only be passed with an if.
#
#  How it works: run() is executed instantly
#  against a model (robot_model.gd) per map, which
#  writes down every move in a TRACE. Then the
#  traces are replayed slowly, one event per tick.
#
#  The current level is remembered between runs
#  (user://robot.cfg), so F5 always comes back to
#  the level you were on.
# ============================================

const VIEW_WIDTH := 1152
const VIEW_HEIGHT := 720
const STATUS_HEIGHT := 144
const BOARD_AREA_HEIGHT := VIEW_HEIGHT - STATUS_HEIGHT    # 576
const BIG_CELL := 96            # one map fills the board area
const MARGIN := 24              # between maps when there are several
const TITLE_HEIGHT := 30
const ART_SIZE := 96.0          # the robot art is drawn for a 96 px cell
const GAP := 2
const DEFAULT_STEP_TIME := 0.25
const FASTEST := 0.05
const SLOWEST := 2.0
const OVERFLOW_REPLAY_LIMIT := 40        # a runaway program shows this many events, then stops
const SAVE_PATH := "user://robot.cfg"
const SCENE_PATH := "res://robot.tscn"
const LEVELS_MENU_PATH := "res://functions/levels_menu.tscn"

const COLOUR_BACK := Color(0.05, 0.055, 0.08)
const COLOUR_FLOOR := Color(0.17, 0.19, 0.26)
const COLOUR_START := Color(0.21, 0.24, 0.32)
const COLOUR_WALL := Color(0.08, 0.09, 0.12)
const COLOUR_BAR := Color(0.11, 0.12, 0.17)
const COLOUR_BAR_GOOD := Color(0.12, 0.42, 0.22)
const COLOUR_BAR_BAD := Color(0.5, 0.14, 0.14)
const COLOUR_BAR_WARN := Color(0.5, 0.36, 0.08)
const COLOUR_TITLE_GOOD := Color(0.45, 0.9, 0.5)
const COLOUR_TITLE_BAD := Color(1, 0.45, 0.45)

const MSG_COMPLETE := "Done! %d lines in run().  N = next level"
const MSG_ALL_COMPLETE := "Every map works! %d lines in run().  N = next"
const MSG_LAST_COMPLETE := "Done! %d lines in run().  That was the last level!"
const MSG_CRASH := "Crashed into a wall after %d steps."
const MSG_OVERFLOW := "Your program never stopped. Check your loop's condition."
const MSG_BAD_FILE := "Only write run() and your own functions in my_robot.gd."
const MSG_NO_RUN := "I can't find func run(): in my_robot.gd"
const MSG_NOTHING := "%s() was given nothing. Did your function return?"
const MSG_NO_COIN := "There's no coin here."
const MSG_NOT_ON_STAR := "Finished, but not on the star."
const MSG_COINS_LEFT := "Finished on the star, but %d coin(s) are still on the floor."
const MSG_EMPTY := "Write your code in run(), then press F5."
const MSG_NEW_LEVEL := "New level! Edit my_robot.gd, then press F5."
const MSG_SAME_CODE := "%d maps - your code has to work on all of them."
const MSG_BROKEN_SCENE := "robot.tscn is missing its %s node."

# Set by the levels menu (or N / P) so the example shows when you arrive at a new idea.
static var show_example_on_start := false

# The model the robot functions act on right now (robot.gd uses it).
var model := RobotModel.new()
var level_number := 1
var variant := 0

# --- on screen ---
var step_time := DEFAULT_STEP_TIME
var problem := ""                 # something wrong with my_robot.gd
var built := false
var line_count := 0
var run_id := 0                   # bumped on every reset, so a stale finish is ignored
var boards: Array[Board] = []     # one per map
var boards_node: Node2D
var step_timer: Timer
var bar: ColorRect
var level_label: Label
var goal_label: Label
var message_label: Label
var stats_label: Label
var commands_label: Label
var example_panel: Control
var example_title: Label
var example_code: Label


# One map on screen: its model, its picture, and how far its replay has got.
class Board:
	var model: RobotModel
	var root: Node2D
	var cell_size := 96
	var cells := {}               # Vector2i -> ColorRect
	var coin_sprites := {}        # Vector2i -> Sprite2D
	var robot: Sprite2D
	var star: Sprite2D
	var bubble: Label
	var title: Label
	var replay_index := 0
	var facing := 0
	var steps := 0
	var done := false
	var tween: Tween


# ---------- setting up ----------

# Everything starts here (not in _ready, so a student writing
# their own _ready() can't switch the engine off by accident).
func _enter_tree() -> void:
	call_deferred("start_up")


func start_up() -> void:
	level_number = saved_level()
	if not bind_nodes():
		return
	built = true
	if show_example_on_start:
		show_example_on_start = false
		reset()
		show_message(MSG_NEW_LEVEL, COLOUR_BAR)
		example_panel.visible = RobotLevels.example_for(level_number) != ""
	else:
		run_program()


# Looks at my_robot.gd. Only functions written in THAT file are listed.
func inspect_student_script() -> void:
	problem = ""
	var script: Script = get_script()
	if script == null:
		return
	for method in script.get_script_method_list():
		if method["name"] in ["_ready", "_process", "_physics_process"]:
			problem = MSG_BAD_FILE
			return
	if not has_method("run"):
		problem = MSG_NO_RUN
		return
	line_count = count_run_lines(script.source_code)


# Load one map of a level into `model`. variant = -1 picks one at random.
# (Only touches the model, so the self-test can use it too.)
func load_level(number: int, which_variant: int = -1) -> void:
	level_number = clampi(number, 1, RobotLevels.count())
	var maps := RobotLevels.maps_for(level_number)
	if which_variant < 0 or which_variant >= maps.size():
		which_variant = randi_range(0, maps.size() - 1)
	variant = which_variant
	model = RobotModel.new()
	model.load_map(maps[variant])


# ---------- remembering progress ----------

static func load_save() -> ConfigFile:
	var save := ConfigFile.new()
	save.load(SAVE_PATH)
	return save


static func saved_level() -> int:
	return clampi(load_save().get_value("robot", "level", 1), 1, RobotLevels.count())


static func save_level(number: int) -> void:
	var save := load_save()
	save.set_value("robot", "level", number)
	save.save(SAVE_PATH)


static func is_done(number: int) -> bool:
	return number in load_save().get_value("robot", "done", [])


static func mark_done(number: int) -> void:
	var save := load_save()
	var done: Array = save.get_value("robot", "done", [])
	if not number in done:
		done.append(number)
	save.set_value("robot", "done", done)
	save.save(SAVE_PATH)


# Go to another level: remember it, and show its example when we get there.
static func go_to_level(tree: SceneTree, number: int) -> void:
	save_level(clampi(number, 1, RobotLevels.count()))
	show_example_on_start = true
	tree.change_scene_to_file(SCENE_PATH)


# ---------- keys ----------

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")
		return
	if event.is_action_pressed("ui_accept"):
		run_program()
		return
	if not (event is InputEventKey) or not event.pressed or event.echo:
		return
	# physical_keycode ignores Shift, so + and = are the same key.
	match event.physical_keycode:
		KEY_N:
			if level_number < RobotLevels.count():
				go_to_level(get_tree(), level_number + 1)
		KEY_P:
			if level_number > 1:
				go_to_level(get_tree(), level_number - 1)
		KEY_L:
			get_tree().change_scene_to_file(LEVELS_MENU_PATH)
		KEY_H:
			example_panel.visible = not example_panel.visible and RobotLevels.example_for(level_number) != ""
		KEY_R:
			reset()
		KEY_EQUAL, KEY_KP_ADD:
			step_time = maxf(FASTEST, step_time / 1.5)
			show_stats()
		KEY_MINUS, KEY_KP_SUBTRACT:
			step_time = minf(SLOWEST, step_time * 1.5)
			show_stats()


# ---------- running and replaying ----------

# Put every map back to the start, run the student's program
# instantly against each one, then replay them all together.
func run_program() -> void:
	reset()
	example_panel.hide()
	inspect_student_script()
	show_stats()
	if problem != "":
		show_message(problem, COLOUR_BAR_BAD)
		return
	var anything := false
	for board in boards:
		model = board.model
		call("run")
		anything = anything or not board.model.trace.is_empty()
	if not anything:
		show_message(MSG_EMPTY, COLOUR_BAR)
		return
	if boards.size() > 1:
		show_message(MSG_SAME_CODE % boards.size(), COLOUR_BAR)
	step_timer.start(step_time)


# Back to the start: one fresh board per map.
func reset() -> void:
	run_id += 1
	step_timer.stop()
	build_boards()
	show_level()
	show_message("", COLOUR_BAR)
	show_stats()


func _on_step_timer_timeout() -> void:
	var still_going := false
	for board in boards:
		if board.done:
			continue
		var limit := OVERFLOW_REPLAY_LIMIT if board.model.overflow else board.model.trace.size()
		if board.replay_index >= limit:
			board.done = true
			show_board_result(board)
			continue
		var event: Dictionary = board.model.trace[board.replay_index]
		board.replay_index += 1
		board.bubble.hide()
		play_event(board, event)
		if event["type"] == "bump":
			board.done = true
			show_board_result(board)
		else:
			still_going = true
	show_stats()
	if still_going:
		step_timer.start(step_time)
	else:
		var this_run := run_id
		get_tree().create_timer(step_time).timeout.connect(func():
			if this_run == run_id:
				finish())


func play_event(board: Board, event: Dictionary) -> void:
	var duration := step_time * 0.8
	var robot := board.robot
	match event["type"]:
		"move":
			board.steps += 1
			board.tween = create_tween()
			board.tween.tween_property(robot, "position", cell_centre(board, event["to"]), duration)
		"turn":
			var new_facing: int = event["facing"]
			var quarter_turns := wrapi(new_facing - board.facing, -2, 2)   # -1 left, +1 right
			board.facing = new_facing
			board.tween = create_tween()
			board.tween.tween_property(robot, "rotation", robot.rotation + quarter_turns * PI / 2, duration)
		"paint":
			var rect: ColorRect = board.cells[event["cell"]]
			board.tween = create_tween()
			board.tween.tween_property(rect, "color", current_paint_colour(), duration)
		"pickup":
			if event["ok"]:
				var coin: Sprite2D = board.coin_sprites[event["cell"]]
				board.tween = create_tween()
				board.tween.tween_property(coin, "scale", Vector2.ZERO, duration)
				board.tween.tween_callback(coin.hide)
			else:
				say_on(board, "No coin here")
		"ask":
			say_on(board, "Wall? yes" if event["answer"] else "Wall? no")
		"nothing":
			pass
		"say":
			say_on(board, event["text"])
		"bump":
			var nudge: Vector2 = Vector2(RobotModel.DIRECTIONS[event["facing"]]) * board.cell_size * 0.23
			var home := robot.position
			board.tween = create_tween()
			board.tween.tween_property(robot, "position", home + nudge, 0.08)
			board.tween.tween_property(robot, "position", home, 0.12)
			board.tween.parallel().tween_property(robot, "modulate", Color(1, 0.4, 0.4), 0.12)


# What one map's run came to: [worked, message, bar colour].
func verdict(m: RobotModel) -> Array:
	if m.got_nothing:
		return [false, MSG_NOTHING % m.nothing_from, COLOUR_BAR_BAD]
	if m.crashed:
		return [false, MSG_CRASH % m.steps_taken(), COLOUR_BAR_BAD]
	if m.overflow:
		return [false, MSG_OVERFLOW, COLOUR_BAR_WARN]
	if m.is_complete():
		return [true, "", COLOUR_BAR_GOOD]
	if not m.is_on_star():
		return [false, MSG_NOT_ON_STAR, COLOUR_BAR_WARN]
	return [false, MSG_COINS_LEFT % m.coins_left(), COLOUR_BAR_WARN]


func show_board_result(board: Board) -> void:
	board.bubble.hide()
	if board.title == null:
		return
	var worked: bool = verdict(board.model)[0]
	board.title.text = board.title.text.split("  ")[0] + ("  ✓" if worked else "  ✗")
	board.title.add_theme_color_override("font_color", COLOUR_TITLE_GOOD if worked else COLOUR_TITLE_BAD)


func finish() -> void:
	step_timer.stop()
	for i in range(boards.size()):
		var result := verdict(boards[i].model)
		if not result[0]:
			var prefix := "Map %d: " % (i + 1) if boards.size() > 1 else ""
			show_message(prefix + result[1], result[2])
			return
	mark_done(level_number)
	show_level()
	var text := MSG_ALL_COMPLETE if boards.size() > 1 else MSG_COMPLETE
	if level_number == RobotLevels.count():
		text = MSG_LAST_COMPLETE
	show_message(text % line_count, COLOUR_BAR_GOOD)


# ---------- building the picture ----------

# Find the scene's nodes: the status bar and the example panel.
func bind_nodes() -> bool:
	bar = get_node_or_null("StatusBar")
	example_panel = get_node_or_null("Example")
	for pair in [["StatusBar", bar], ["Example", example_panel]]:
		if pair[1] == null:
			push_error(MSG_BROKEN_SCENE % pair[0])
			return false
	level_label = bar.get_node("LevelLabel")
	goal_label = bar.get_node("GoalLabel")
	message_label = bar.get_node("MessageLabel")
	stats_label = bar.get_node("StatsLabel")
	commands_label = bar.get_node("CommandsLabel")
	example_title = example_panel.get_node("Title")
	example_code = example_panel.get_node("Code")
	commands_label.text = RobotLevels.COMMANDS
	example_panel.hide()

	boards_node = Node2D.new()
	boards_node.name = "Boards"
	add_child(boards_node)
	move_child(boards_node, 0)

	step_timer = Timer.new()
	step_timer.name = "StepTimer"
	step_timer.one_shot = true
	step_timer.timeout.connect(_on_step_timer_timeout)
	add_child(step_timer)
	return true


# One map fills the board area. Two sit side by side. Three or four go two by two.
func board_layout(count: int) -> Dictionary:
	if count == 1:
		return { "columns": 1, "rows": 1, "cell": BIG_CELL, "title": 0 }
	var columns := 2
	var rows := ceili(count / 2.0)
	var across := floori((VIEW_WIDTH - MARGIN * (columns + 1)) / float(RobotModel.COLUMNS * columns))
	var down := floori((BOARD_AREA_HEIGHT - MARGIN * (rows + 1) - TITLE_HEIGHT * rows) / float(RobotModel.ROWS * rows))
	return { "columns": columns, "rows": rows, "cell": mini(across, down), "title": TITLE_HEIGHT }


func build_boards() -> void:
	if not built:
		return
	for board in boards:
		if board.tween != null:
			board.tween.kill()
	for child in boards_node.get_children():
		child.queue_free()
	boards.clear()
	var maps := RobotLevels.maps_for(level_number)
	var layout := board_layout(maps.size())
	var cell: int = layout["cell"]
	var width: int = cell * RobotModel.COLUMNS
	var height: int = cell * RobotModel.ROWS + layout["title"]
	var columns: int = layout["columns"]
	var rows: int = layout["rows"]
	var spare_x := float(VIEW_WIDTH - columns * width)
	var spare_y := float(BOARD_AREA_HEIGHT - rows * height)
	for i in range(maps.size()):
		var m := RobotModel.new()
		m.load_map(maps[i])
		var column := i % columns
		var row := floori(i / float(columns))
		var at := Vector2(
			spare_x / (columns + 1) * (column + 1) + width * column,
			spare_y / (rows + 1) * (row + 1) + height * row)
		if maps.size() == 1:
			at = Vector2.ZERO
		boards.append(make_board(m, cell, at, "Map %d" % (i + 1) if maps.size() > 1 else ""))
	model = boards[0].model


func make_board(m: RobotModel, cell: int, at: Vector2, title_text: String) -> Board:
	var board := Board.new()
	board.model = m
	board.cell_size = cell
	board.root = Node2D.new()
	board.root.position = at
	boards_node.add_child(board.root)
	var top := 0
	if title_text != "":
		board.title = Label.new()
		board.title.text = title_text
		board.title.add_theme_font_size_override("font_size", 20)
		board.title.position = Vector2(0, 0)
		board.root.add_child(board.title)
		top = TITLE_HEIGHT
	var back := ColorRect.new()
	back.color = COLOUR_BACK
	back.position = Vector2(0, top)
	back.size = Vector2(cell * RobotModel.COLUMNS, cell * RobotModel.ROWS)
	board.root.add_child(back)
	var grid := Node2D.new()
	grid.position = Vector2(0, top)
	board.root.add_child(grid)
	for y in range(RobotModel.ROWS):
		for x in range(RobotModel.COLUMNS):
			var here := Vector2i(x, y)
			var rect := ColorRect.new()
			rect.position = Vector2(x * cell + GAP / 2.0, y * cell + GAP / 2.0)
			rect.size = Vector2(cell - GAP, cell - GAP)
			if m.walls.has(here):
				rect.color = COLOUR_WALL
			elif here == m.start:
				rect.color = COLOUR_START
			else:
				rect.color = COLOUR_FLOOR
			grid.add_child(rect)
			board.cells[here] = rect
	var art_scale := Vector2.ONE * (cell / ART_SIZE)
	for here in m.coins.keys():
		var coin := Sprite2D.new()
		coin.texture = load("res://functions/art/coin.svg")
		coin.scale = art_scale
		coin.position = Vector2(here) * cell + Vector2.ONE * cell / 2.0
		grid.add_child(coin)
		board.coin_sprites[here] = coin
	board.star = Sprite2D.new()
	board.star.texture = load("res://functions/art/star.svg")
	board.star.scale = art_scale
	board.star.visible = m.star.x >= 0
	board.star.position = Vector2(m.star) * cell + Vector2.ONE * cell / 2.0
	grid.add_child(board.star)
	board.robot = Sprite2D.new()
	board.robot.texture = load("res://functions/art/robot.svg")
	board.robot.scale = art_scale
	board.robot.position = Vector2(m.start) * cell + Vector2.ONE * cell / 2.0
	grid.add_child(board.robot)
	board.bubble = Label.new()
	board.bubble.add_theme_font_size_override("font_size", maxi(14, int(cell * 0.23)))
	board.bubble.add_theme_color_override("font_color", Color(0.1, 0.1, 0.12))
	var style := StyleBoxFlat.new()
	style.bg_color = Color(1, 1, 1, 0.95)
	style.set_corner_radius_all(10)
	style.set_content_margin_all(maxi(4, int(cell * 0.1)))
	board.bubble.add_theme_stylebox_override("normal", style)
	board.bubble.z_index = 3
	board.bubble.hide()
	grid.add_child(board.bubble)
	return board


func cell_centre(board: Board, cell: Vector2i) -> Vector2:
	return Vector2(cell) * board.cell_size + Vector2.ONE * board.cell_size / 2.0


func say_on(board: Board, text: String) -> void:
	var bubble := board.bubble
	bubble.text = text
	bubble.reset_size()
	var at := board.robot.position
	var width := board.cell_size * RobotModel.COLUMNS
	var above := at.y > board.cell_size
	bubble.position = Vector2(
		clampf(at.x - bubble.size.x / 2.0, 4.0, width - bubble.size.x - 4.0),
		at.y - board.cell_size / 2.0 - bubble.size.y - 6.0 if above else at.y + board.cell_size / 2.0 + 6.0)
	bubble.show()


func current_paint_colour() -> Color:
	var colour = get("paint_colour")
	if colour is Color:
		return colour
	return Color.SKY_BLUE


# ---------- the status bar and the example ----------

func show_level() -> void:
	var level: Dictionary = RobotLevels.LEVELS[level_number - 1]
	var tick := "  ✓" if is_done(level_number) else ""
	level_label.text = "Level %d of %d · %s%s" % [level_number, RobotLevels.count(), level["name"], tick]
	goal_label.text = level["goal"]
	example_title.text = "New idea:  " + RobotLevels.idea_for(level_number)
	example_code.text = RobotLevels.example_for(level_number)


func show_message(text: String, colour: Color) -> void:
	message_label.text = text
	bar.color = colour


func show_stats() -> void:
	var steps := 0
	for board in boards:
		steps = maxi(steps, board.steps)
	stats_label.text = "%d steps · %d lines in run() · %.2f s per step" % [steps, line_count, step_time]


# Counts the lines inside run(): non-blank, non-comment.
# Your own functions are free - that's the point of writing them.
static func count_run_lines(source: String) -> int:
	var total := 0
	var in_run := false
	for raw_line in source.split("\n"):
		var line := raw_line.strip_edges()
		if line == "" or line.begins_with("#"):
			continue
		var indented := raw_line.begins_with("\t") or raw_line.begins_with(" ")
		if not indented:
			in_run = line.begins_with("func run(")
		elif in_run:
			total += 1
	return total
