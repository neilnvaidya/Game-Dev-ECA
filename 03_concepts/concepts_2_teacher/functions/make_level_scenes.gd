extends SceneTree

# ============================================
#  MAKE LEVEL SCENES  (teacher tool, headless)
#  Writes functions/level_XX/level_XX.tscn for
#  every level in levels.gd, so each level can
#  be seen and planned in the editor.
#  Run again after changing a map:
#  godot --headless --path . --script res://functions/make_level_scenes.gd
#  Levels with several maps show their first one.
# ============================================

const CELL := 96
const GAP := 2


func _init():
	for n in range(1, RobotLevels.count() + 1):
		write_scene(n)
	print("wrote %d level scenes" % RobotLevels.count())
	quit()


func colour(c: Color) -> String:
	return "Color(%.3f, %.3f, %.3f, 1)" % [c.r, c.g, c.b]


func write_scene(n: int) -> void:
	var level: Dictionary = RobotLevels.LEVELS[n - 1]
	var model := RobotModel.new()
	model.load_map(RobotLevels.maps_for(n)[0])
	var nn := "%02d" % n
	var t := ""
	t += '[gd_scene load_steps=5 format=3]\n\n'
	t += '[ext_resource type="Script" path="res://functions/level_%s/level_%s_robot.gd" id="1_robot"]\n' % [nn, nn]
	t += '[ext_resource type="Texture2D" path="res://functions/art/robot.svg" id="2_robot"]\n'
	t += '[ext_resource type="Texture2D" path="res://functions/art/star.svg" id="3_star"]\n'
	t += '[ext_resource type="Texture2D" path="res://functions/art/coin.svg" id="4_coin"]\n\n'
	t += '[node name="Level%s" type="Node2D"]\n\n' % nn
	t += '[node name="Board" type="ColorRect" parent="."]\noffset_right = %d.0\noffset_bottom = %d.0\ncolor = %s\n\n' % [RobotEngine.GRID_WIDTH, RobotEngine.GRID_HEIGHT, colour(RobotEngine.COLOUR_BACK)]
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
	for cell in model.coins.keys():
		t += '[node name="Coin_%d_%d" type="Sprite2D" parent="Coins"]\nposition = Vector2(%d, %d)\ntexture = ExtResource("4_coin")\n\n' % [cell.x, cell.y, cell.x * CELL + CELL / 2, cell.y * CELL + CELL / 2]
	t += '[node name="Star" type="Sprite2D" parent="."]\nposition = Vector2(%d, %d)\ntexture = ExtResource("3_star")\n\n' % [model.star.x * CELL + CELL / 2, model.star.y * CELL + CELL / 2]
	t += '[node name="Robot" type="Sprite2D" parent="."]\nz_index = 2\nposition = Vector2(%d, %d)\ntexture = ExtResource("2_robot")\nscript = ExtResource("1_robot")\n\n' % [model.start.x * CELL + CELL / 2, model.start.y * CELL + CELL / 2]
	t += '[node name="StatusBar" type="ColorRect" parent="."]\noffset_top = %d.0\noffset_right = %d.0\noffset_bottom = %d.0\ncolor = %s\n\n' % [RobotEngine.GRID_HEIGHT, RobotEngine.GRID_WIDTH, RobotEngine.GRID_HEIGHT + RobotEngine.STATUS_HEIGHT, colour(RobotEngine.COLOUR_BAR)]
	t += label("LevelLabel", 16, 6, 560, 30, 24, 0, "Level " + level["name"], 1.0)
	t += label("MessageLabel", 560, 6, 576, 30, 24, 2, "", 1.0)
	t += label("GoalLabel", 16, 34, 700, 20, 16, 0, level["goal"], 0.7)
	t += label("StatsLabel", 716, 34, 420, 20, 16, 2, "", 0.7)
	t += label("Hints", 16, 53, 1120, 16, 13, 0, "SPACE  run again      R  reset      +  -  speed      ESC  menu      (F6 in the editor runs this level)", 0.4)
	var f := FileAccess.open("res://functions/level_%s/level_%s.tscn" % [nn, nn], FileAccess.WRITE)
	f.store_string(t)
	f.close()


func label(name: String, x: int, y: int, w: int, h: int, size: int, align: int, text: String, alpha: float) -> String:
	var s := '[node name="%s" type="Label" parent="StatusBar"]\n' % name
	if alpha < 1.0:
		s += 'modulate = Color(1, 1, 1, %.1f)\n' % alpha
	s += 'offset_left = %d.0\noffset_top = %d.0\noffset_right = %d.0\noffset_bottom = %d.0\n' % [x, y, x + w, y + h]
	s += 'theme_override_font_sizes/font_size = %d\n' % size
	if text != "":
		s += 'text = "%s"\n' % text.replace('"', '\\"')
	if align != 0:
		s += 'horizontal_alignment = %d\n' % align
	s += 'clip_text = true\ntext_overrun_behavior = 3\n\n'
	return s
