class_name RobotEngine
extends Sprite2D

# ============================================
#  ROBOT ENGINE
#  The robot's brain. robot.gd extends this and
#  holds the functions students call (forward(),
#  turn_left() ...). my_robot.gd, the one file
#  students edit, extends Robot.
#  Students never edit this file.
#
#  The Robot node sits in res://robot.tscn next to
#  Cells, Coins, Star, StatusBar and Example. That
#  scene is written by make_robot_scene.gd.
#
#  The current level is remembered between runs
#  (user://robot.cfg), so F5 always comes back to
#  the level you were on.
#
#  How it works: run() is executed instantly
#  against the model (robot_model.gd), which
#  writes down every move in a TRACE. Then the
#  trace is replayed slowly, one event at a
#  time, so you can watch the program happen.
# ============================================

const CELL := 96
const GAP := 2
const GRID_WIDTH := CELL * RobotModel.COLUMNS      # 1152
const GRID_HEIGHT := CELL * RobotModel.ROWS        # 576
const STATUS_HEIGHT := 144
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

const MSG_COMPLETE := "Level complete! %d lines in run().  Press N for the next level."
const MSG_LAST_COMPLETE := "Level complete! %d lines in run().  That was the last level!"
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
const MSG_BROKEN_SCENE := "robot.tscn is missing its %s node."

# Set by the levels menu (or N / P) so the example shows when you arrive at a new idea.
static var show_example_on_start := false

var model := RobotModel.new()
var level_number := 1
var variant := 0

# --- replay state (only used when the scene is on screen) ---
var step_time := DEFAULT_STEP_TIME
var problem := ""                 # something wrong with my_robot.gd
var built := false
var replay_index := 0
var replay_facing := 0
var replay_steps := 0
var line_count := 0
var cells: Node2D                 # Cells/Cell_x_y ColorRects, one per grid square
var coins_node: Node2D            # holds one Sprite2D per coin still on the floor
var coin_sprites := {}            # Vector2i -> Sprite2D
var star_sprite: Sprite2D
var bubble: Label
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
var active_tween: Tween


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


# Load a level. variant = -1 picks one of its maps at random.
# (Only touches the model, so the self-test can use it too.)
func load_level(number: int, which_variant: int = -1) -> void:
	level_number = clampi(number, 1, RobotLevels.count())
	var maps := RobotLevels.maps_for(level_number)
	if which_variant < 0 or which_variant >= maps.size():
		which_variant = randi_range(0, maps.size() - 1)
	variant = which_variant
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

# Put the level back to the start, run the student's program
# instantly against the model, then replay what it recorded.
func run_program() -> void:
	reset()
	example_panel.hide()
	inspect_student_script()
	show_stats()
	if problem != "":
		show_message(problem, COLOUR_BAR_BAD)
		return
	call("run")
	if model.trace.is_empty():
		show_message(MSG_EMPTY, COLOUR_BAR)
		return
	if model.overflow:
		show_message(MSG_OVERFLOW, COLOUR_BAR_WARN)
	step_timer.start(step_time)


# Back to the start, and pick a fresh map if the level has several.
func reset() -> void:
	step_timer.stop()
	if active_tween != null:
		active_tween.kill()
	load_level(level_number, -1)
	replay_index = 0
	replay_facing = 0
	replay_steps = 0
	rebuild_board()
	show_level()
	show_message("", COLOUR_BAR)
	show_stats()


func _on_step_timer_timeout() -> void:
	var limit := OVERFLOW_REPLAY_LIMIT if model.overflow else model.trace.size()
	if replay_index >= limit:
		finish()
		return
	var event: Dictionary = model.trace[replay_index]
	replay_index += 1
	bubble.hide()
	play_event(event)
	if event["type"] == "bump":
		return
	step_timer.start(step_time)


func play_event(event: Dictionary) -> void:
	var duration := step_time * 0.8
	match event["type"]:
		"move":
			replay_steps += 1
			show_stats()
			active_tween = create_tween()
			active_tween.tween_property(self, "position", cell_centre(event["to"]), duration)
		"turn":
			var new_facing: int = event["facing"]
			var quarter_turns := wrapi(new_facing - replay_facing, -2, 2)   # -1 left, +1 right
			replay_facing = new_facing
			active_tween = create_tween()
			active_tween.tween_property(self, "rotation", rotation + quarter_turns * PI / 2, duration)
		"paint":
			var rect: ColorRect = floor_rect(event["cell"])
			active_tween = create_tween()
			active_tween.tween_property(rect, "color", current_paint_colour(), duration)
		"pickup":
			if event["ok"]:
				var coin: Sprite2D = coin_sprites[event["cell"]]
				active_tween = create_tween()
				active_tween.tween_property(coin, "scale", Vector2.ZERO, duration)
				active_tween.tween_callback(coin.hide)
			else:
				show_message(MSG_NO_COIN, COLOUR_BAR)
		"nothing":
			pass
		"say":
			bubble.text = event["text"]
			bubble.reset_size()
			place_bubble(position)
			bubble.show()
		"bump":
			var nudge: Vector2 = Vector2(RobotModel.DIRECTIONS[event["facing"]]) * 22.0
			var home := position
			active_tween = create_tween()
			active_tween.tween_property(self, "position", home + nudge, 0.08)
			active_tween.tween_property(self, "position", home, 0.12)
			active_tween.parallel().tween_property(self, "modulate", Color(1, 0.4, 0.4), 0.12)
			active_tween.tween_callback(finish)


func finish() -> void:
	step_timer.stop()
	bubble.hide()
	if model.got_nothing:
		show_message(MSG_NOTHING % model.nothing_from, COLOUR_BAR_BAD)
	elif model.crashed:
		show_message(MSG_CRASH % model.steps_taken(), COLOUR_BAR_BAD)
	elif model.overflow:
		show_message(MSG_OVERFLOW, COLOUR_BAR_WARN)
	elif model.is_complete():
		mark_done(level_number)
		var last := level_number == RobotLevels.count()
		show_message((MSG_LAST_COMPLETE if last else MSG_COMPLETE) % line_count, COLOUR_BAR_GOOD)
	elif not model.is_on_star():
		show_message(MSG_NOT_ON_STAR, COLOUR_BAR_WARN)
	else:
		show_message(MSG_COINS_LEFT % model.coins_left(), COLOUR_BAR_WARN)


# ---------- building the picture ----------

# Find the scene's nodes (they live next to the Robot in robot.tscn).
func bind_nodes() -> bool:
	var root := get_parent()
	cells = root.get_node_or_null("Cells")
	coins_node = root.get_node_or_null("Coins")
	star_sprite = root.get_node_or_null("Star")
	bar = root.get_node_or_null("StatusBar")
	example_panel = root.get_node_or_null("Example")
	for pair in [["Cells", cells], ["Coins", coins_node], ["Star", star_sprite], ["StatusBar", bar], ["Example", example_panel]]:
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

	bubble = Label.new()
	bubble.z_index = 3
	bubble.add_theme_font_size_override("font_size", 22)
	bubble.add_theme_color_override("font_color", Color(0.1, 0.1, 0.12))
	var style := StyleBoxFlat.new()
	style.bg_color = Color(1, 1, 1, 0.95)
	style.set_corner_radius_all(10)
	style.set_content_margin_all(10)
	bubble.add_theme_stylebox_override("normal", style)
	bubble.hide()
	root.add_child(bubble)

	step_timer = Timer.new()
	step_timer.name = "StepTimer"
	step_timer.one_shot = true
	step_timer.timeout.connect(_on_step_timer_timeout)
	add_child(step_timer)
	return true


# Paint the floor, walls, coins, star and robot to match the model's map.
func rebuild_board() -> void:
	if not built:
		return
	for y in range(RobotModel.ROWS):
		for x in range(RobotModel.COLUMNS):
			var cell := Vector2i(x, y)
			var rect: ColorRect = floor_rect(cell)
			if model.walls.has(cell):
				rect.color = COLOUR_WALL
			elif cell == model.start:
				rect.color = COLOUR_START
			else:
				rect.color = COLOUR_FLOOR
	for coin in coins_node.get_children():
		coin.queue_free()
	coin_sprites.clear()
	for cell in model.coins.keys():
		var coin := Sprite2D.new()
		coin.name = "Coin_%d_%d" % [cell.x, cell.y]
		coin.texture = load("res://functions/art/coin.svg")
		coin.position = cell_centre(cell)
		coins_node.add_child(coin)
		coin_sprites[cell] = coin
	star_sprite.visible = model.star.x >= 0
	star_sprite.position = cell_centre(model.star)
	position = cell_centre(model.start)
	rotation = 0.0
	modulate = Color.WHITE
	bubble.hide()


func floor_rect(cell: Vector2i) -> ColorRect:
	return cells.get_node("Cell_%d_%d" % [cell.x, cell.y])


func cell_centre(cell: Vector2i) -> Vector2:
	return Vector2(cell.x * CELL + CELL / 2.0, cell.y * CELL + CELL / 2.0)


func place_bubble(robot_at: Vector2) -> void:
	var above := robot_at.y > CELL
	bubble.position = Vector2(
		clampf(robot_at.x - bubble.size.x / 2.0, 4.0, GRID_WIDTH - bubble.size.x - 4.0),
		robot_at.y - CELL / 2.0 - bubble.size.y - 6.0 if above else robot_at.y + CELL / 2.0 + 6.0)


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
	var example := RobotLevels.example_for(level_number)
	example_title.text = "New idea:  " + RobotLevels.idea_for(level_number)
	example_code.text = example
	place_example()


# Put the example over whichever half of the board has less floor on it.
func place_example() -> void:
	var left := 0
	var right := 0
	for y in range(RobotModel.ROWS):
		for x in range(RobotModel.COLUMNS):
			if not model.walls.has(Vector2i(x, y)):
				if x < RobotModel.COLUMNS / 2:
					left += 1
				else:
					right += 1
	example_panel.position.x = 24.0 if left <= right else GRID_WIDTH - example_panel.size.x - 24.0


func show_message(text: String, colour: Color) -> void:
	message_label.text = text
	bar.color = colour


func show_stats() -> void:
	stats_label.text = "%d steps · %d lines in run() · %.2f s per step" % [replay_steps, line_count, step_time]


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
