extends Control


func _ready():
	for i in range(RobotLevels.count()):
		var number = i + 1
		var button = Button.new()
		var tick = "✓  " if RobotEngine.is_done(number) else ""
		button.text = tick + str(number) + " · " + RobotLevels.LEVELS[i]["name"]
		button.custom_minimum_size = Vector2(333, 34)
		button.add_theme_font_size_override("font_size", 17)
		if number == RobotEngine.saved_level():
			button.add_theme_color_override("font_color", Color(1, 0.85, 0.3))
		button.pressed.connect(open_level.bind(number))
		$Buttons.add_child(button)


func open_level(number):
	RobotEngine.go_to_level(get_tree(), number)


func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://robot.tscn")
