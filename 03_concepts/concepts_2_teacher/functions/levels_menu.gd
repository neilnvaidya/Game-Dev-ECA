extends Control

# ============================================
#  FUNCTIONS - pick a level
#  (Or open level_XX.gd in the editor and press F6.)
# ============================================


func _ready():
	for i in range(RobotLevels.count()):
		var button = Button.new()
		button.text = RobotLevels.LEVELS[i]["name"]
		button.custom_minimum_size = Vector2(333, 34)
		button.add_theme_font_size_override("font_size", 17)
		button.pressed.connect(open_level.bind(i + 1))
		$Buttons.add_child(button)


func open_level(number):
	get_tree().change_scene_to_file("res://functions/level_%02d/level_%02d.tscn" % [number, number])


func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")
