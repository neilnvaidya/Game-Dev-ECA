extends SceneTree

# ============================================
#  MAKE ROBOT SCENE  (teacher tool, headless)
#  Writes res://robot.tscn: the board, the robot,
#  the status bar and the example panel. The
#  board shows level 1; the engine recolours it
#  for whichever level is being played.
#  godot --headless --path . --script res://functions/make_robot_scene.gd
# ============================================

const CELL := 96
const GAP := 2
const BAR_TOP := RobotEngine.GRID_HEIGHT
const WIDTH := RobotEngine.GRID_WIDTH


func _init():
	write_scene()
	print("wrote res://robot.tscn")
	quit()


func colour(c: Color, a: float = 1.0) -> String:
	return "Color(%.3f, %.3f, %.3f, %.2f)" % [c.r, c.g, c.b, a]


func write_scene() -> void:
	var model := RobotModel.new()
	model.load_map(RobotLevels.maps_for(1)[0])
	var t := ""
	t += '[gd_scene format=3]\n\n'
	t += '[ext_resource type="Script" path="res://my_robot.gd" id="1_robot"]\n'
	t += '[ext_resource type="Texture2D" path="res://functions/art/robot.svg" id="2_robot"]\n'
	t += '[ext_resource type="Texture2D" path="res://functions/art/star.svg" id="3_star"]\n\n'
	t += '[sub_resource type="SystemFont" id="Font_mono"]\nfont_names = PackedStringArray("Menlo", "Consolas", "DejaVu Sans Mono", "Liberation Mono", "monospace")\n\n'
	t += '[sub_resource type="StyleBoxFlat" id="Style_example"]\nbg_color = Color(0.07, 0.08, 0.11, 0.96)\nborder_width_left = 3\nborder_width_top = 3\nborder_width_right = 3\nborder_width_bottom = 3\nborder_color = Color(0.45, 0.75, 1, 1)\ncorner_radius_top_left = 12\ncorner_radius_top_right = 12\ncorner_radius_bottom_right = 12\ncorner_radius_bottom_left = 12\n\n'
	t += '[node name="RobotLevel" type="Node2D"]\n\n'
	t += '[node name="Board" type="ColorRect" parent="."]\noffset_right = %d.0\noffset_bottom = %d.0\ncolor = %s\n\n' % [WIDTH, RobotEngine.GRID_HEIGHT, colour(RobotEngine.COLOUR_BACK)]
	t += '[node name="Cells" type="Node2D" parent="."]\n\n'
	for y in range(RobotModel.ROWS):
		for x in range(RobotModel.COLUMNS):
			var here := Vector2i(x, y)
			var c := RobotEngine.COLOUR_FLOOR
			if model.walls.has(here):
				c = RobotEngine.COLOUR_WALL
			elif here == model.start:
				c = RobotEngine.COLOUR_START
			t += '[node name="Cell_%d_%d" type="ColorRect" parent="Cells"]\n' % [x, y]
			t += 'offset_left = %d.0\noffset_top = %d.0\noffset_right = %d.0\noffset_bottom = %d.0\ncolor = %s\n\n' % [
				x * CELL + GAP / 2, y * CELL + GAP / 2, (x + 1) * CELL - GAP / 2, (y + 1) * CELL - GAP / 2, colour(c)]
	t += '[node name="Coins" type="Node2D" parent="."]\nz_index = 1\n\n'
	t += '[node name="Star" type="Sprite2D" parent="."]\nposition = Vector2(%d, %d)\ntexture = ExtResource("3_star")\n\n' % [model.star.x * CELL + CELL / 2, model.star.y * CELL + CELL / 2]
	t += '[node name="Robot" type="Sprite2D" parent="."]\nz_index = 2\nposition = Vector2(%d, %d)\ntexture = ExtResource("2_robot")\nscript = ExtResource("1_robot")\n\n' % [model.start.x * CELL + CELL / 2, model.start.y * CELL + CELL / 2]

	t += '[node name="StatusBar" type="ColorRect" parent="."]\noffset_top = %d.0\noffset_right = %d.0\noffset_bottom = %d.0\ncolor = %s\n\n' % [BAR_TOP, WIDTH, BAR_TOP + RobotEngine.STATUS_HEIGHT, colour(RobotEngine.COLOUR_BAR)]
	t += label("LevelLabel", 16, 8, 520, 34, 26, 0, "", 1.0, false)
	t += label("MessageLabel", 540, 8, 596, 34, 22, 2, "", 1.0, false)
	t += label("GoalLabel", 16, 44, 700, 26, 20, 0, "", 0.85, false)
	t += label("StatsLabel", 716, 46, 420, 22, 16, 2, "", 0.6, false)
	t += label("CommandsLabel", 16, 78, 1120, 26, 17, 0, "", 0.95, true)
	t += label("Keys", 16, 112, 1120, 22, 15, 0, "F5 run my_robot.gd     SPACE run again     N next level     P previous     H example     L all levels     + -  speed     ESC menu", 0.5, false)

	t += '[node name="Example" type="Panel" parent="."]\nvisible = false\nz_index = 5\noffset_left = 336.0\noffset_top = 70.0\noffset_right = 816.0\noffset_bottom = 500.0\ntheme_override_styles/panel = SubResource("Style_example")\n\n'
	t += '[node name="Title" type="Label" parent="Example"]\noffset_left = 24.0\noffset_top = 16.0\noffset_right = 456.0\noffset_bottom = 50.0\ntheme_override_font_sizes/font_size = 24\ntheme_override_colors/font_color = Color(0.55, 0.82, 1, 1)\ntext = "New idea"\n\n'
	t += '[node name="Code" type="Label" parent="Example"]\noffset_left = 24.0\noffset_top = 62.0\noffset_right = 456.0\noffset_bottom = 380.0\ntheme_override_fonts/font = SubResource("Font_mono")\ntheme_override_font_sizes/font_size = 22\n\n'
	t += '[node name="Hint" type="Label" parent="Example"]\nmodulate = Color(1, 1, 1, 0.55)\noffset_left = 24.0\noffset_top = 392.0\noffset_right = 456.0\noffset_bottom = 418.0\ntheme_override_font_sizes/font_size = 15\ntext = "An example - not the answer.  H hides this."\n\n'
	var f := FileAccess.open("res://robot.tscn", FileAccess.WRITE)
	f.store_string(t)
	f.close()


func label(name: String, x: int, y: int, w: int, h: int, size: int, align: int, text: String, alpha: float, mono: bool) -> String:
	var s := '[node name="%s" type="Label" parent="StatusBar"]\n' % name
	if alpha < 1.0:
		s += 'modulate = Color(1, 1, 1, %.2f)\n' % alpha
	s += 'offset_left = %d.0\noffset_top = %d.0\noffset_right = %d.0\noffset_bottom = %d.0\n' % [x, y, x + w, y + h]
	if mono:
		s += 'theme_override_fonts/font = SubResource("Font_mono")\n'
	s += 'theme_override_font_sizes/font_size = %d\n' % size
	if text != "":
		s += 'text = "%s"\n' % text.replace('"', '\\"')
	if align != 0:
		s += 'horizontal_alignment = %d\n' % align
	s += 'clip_text = true\ntext_overrun_behavior = 3\n\n'
	return s
